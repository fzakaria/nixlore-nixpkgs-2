From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.graphqlclient: init at 0.2.4
Date: Thu, 15 Jul 2021 13:46:07 +0000
Message-ID: <130261.rc670477252@nixpkgs.nixlore.dev>
In-Reply-To: <130261.patch.1f94231db253@nixpkgs.nixlore.dev>
References: <130261@nixpkgs.nixlore.dev> <130261.patch.1f94231db253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130261#discussion_r670477252
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graphqlclient/default.nix b/pkgs/development/python-modules/graphqlclient/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "0b6r3ng78qsn7c9zksx4rgdkmp5296d40kbmjn8q614cz0ymyc5k";
> +  };
> +  checkInputs = [
> +      six
> +    ];
> +
> +  meta = with lib; {
> +    description = "Simple GraphQL client for Python 2.7+";

I don't think that version details add value in the description.

```suggestion
    description = "Simple GraphQL client for Python";
```
