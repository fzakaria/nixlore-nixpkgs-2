From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nyan: init at 0.2.0
Date: Thu, 24 Nov 2022 23:22:52 +0000
Message-ID: <202714.rc1031907390@nixpkgs.nixlore.dev>
In-Reply-To: <202714.patch.00d09000d76b@nixpkgs.nixlore.dev>
References: <202714@nixpkgs.nixlore.dev> <202714.patch.00d09000d76b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202714#discussion_r1031907390
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nyan/default.nix b/pkgs/development/libraries/nyan/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +	];
> +
> +	buildInputs = [
> +		flex
> +	];
> +
> +	meta = with lib; {
> +		description = "Data description language. A mixture of python, json, patch, wml, yaml and some new ideas";

Short `description` should be short, one sentence. There is no problem being a bit vague here:

```suggestion
		description = "A data description language";
```
