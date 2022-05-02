From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools ca-certificates.crt helper
Date: Mon, 02 May 2022 06:11:01 +0000
Message-ID: <170906.rc862608092@nixpkgs.nixlore.dev>
In-Reply-To: <170906.patch.c9d8e34fc44c@nixpkgs.nixlore.dev>
References: <170906@nixpkgs.nixlore.dev> <170906.patch.c9d8e34fc44c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170906#discussion_r862608092
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
> @@ -292,7 +292,44 @@ The parameters relative to the base image have the same synopsis as described in
> [...]
> +
> +### fakeNss {#sssec-pkgs-dockerTools-helpers-fakeNss}
> +
> +Provides `/etc/passwd` and `/etc/group` that contain root and nobody.
> +Useful when packaging binaries that insist on using nss to look up
> +username/groups (like nginx).
> +
> +### shadowSetup {#sssec-pkgs-dockerTools-helpers-shadowSetup}

```suggestion
### shadowSetup {#ssec-pkgs-dockerTools-shadowSetup}
```

Preserve anchor.
