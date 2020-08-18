From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mozwire: init at 0.4.1
Date: Tue, 18 Aug 2020 23:11:13 +0000
Message-ID: <95754.rc472543014@nixpkgs.nixlore.dev>
In-Reply-To: <95754.patch.2e3621ae1bbc@nixpkgs.nixlore.dev>
References: <95754@nixpkgs.nixlore.dev> <95754.patch.2e3621ae1bbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95754#discussion_r472543014
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mozwire/default.nix b/pkgs/tools/networking/mozwire/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "NilsIrl";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1slfb6m22vzglnrxahlhdcwzwpf3b817mskdx628s92mjzngzyih";
> +  };
> +
> +  cargoSha256 = "0b00j8vn1vvvphcyv8li7i73pq66sq6dr4wc1w4s3pppa151xr55";
> +  verifyCargoDeps = true;

This is option was removed.

```suggestion
```
