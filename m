From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Sat, 09 Jul 2022 11:46:25 +0000
Message-ID: <167249.rc917258573@nixpkgs.nixlore.dev>
In-Reply-To: <167249@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#discussion_r917258573
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11575,6 +11575,16 @@
> [...]
>    };
> +  seberm = {
> +    email = "seberm@seberm.com";
> +    github = "seberm";
> +    githubId = 212597;
> +    name = "Otto Sabart";
> +    keys = [{
> +      longkeyid = "rsa4096/0x1FA2DBE674387CC3";

```suggestion
```
Otherwise ofborg raises this error: `error: The option lib.maintainers.seberm.keys.[definition 1-entry 1].longkeyid does not exist.`
