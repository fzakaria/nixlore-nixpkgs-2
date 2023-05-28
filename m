From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-ndn: init at 0.3-3
Date: Sun, 28 May 2023 15:32:48 +0000
Message-ID: <234582.rc1208579269@nixpkgs.nixlore.dev>
In-Reply-To: <234582.patch.8bfc55497106@nixpkgs.nixlore.dev>
References: <234582@nixpkgs.nixlore.dev> <234582.patch.8bfc55497106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234582#discussion_r1208579269
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ndn/default.nix b/pkgs/development/python-modules/python-ndn/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +
> +  pythonImportChecks = [ "ndn" ];
> +
> +  meta = with lib; {
> +    description = "An NDN client library with AsyncIO support in Python 3";
> +    homepage = "https://github.com/named-data/python-ndn";
> +    changelog = "https://github.com/named-data/python-ndn/blob/master/CHANGELOG.rst#03-1-2022-03-20";

My guess is that `nix-update` wouldn't be able to add the changelog to the commit message.

```suggestion
    changelog = "https://github.com/named-data/python-ndn/blob/v${version}/CHANGELOG.rst";
```
