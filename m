From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: add systemd chapter
Date: Fri, 17 Dec 2021 08:41:33 +0000
Message-ID: <142282.rc771201723@nixpkgs.nixlore.dev>
In-Reply-To: <142282.patch.f871c0428256@nixpkgs.nixlore.dev>
References: <142282@nixpkgs.nixlore.dev> <142282.patch.f871c0428256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142282#discussion_r771201723
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/systemd-environment-and-secrets.section.md b/nixos/doc/manual/development/systemd-environment-and-secrets.section.md
> @@ -0,0 +1,32 @@
> [...]
> +The `environment` attribute is used to pass environment variables to the systemd service.
> +```
> +environment = {
> +  MY_ENV_VAR = "Something blue";
> +}
> +```
> +
> +A file can be passed as well with `environmentFile`. If both are passed, `environmentFile` takes precedence over `environment`

```suggestion
A file can be passed in with `environmentFile`. If both are used, `environmentFile` takes precedence over `environment`
```
