From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gephi: 0.9.6 -> 0.10.1
Date: Tue, 06 Jun 2023 19:44:08 +0000
Message-ID: <218669.rc1220225948@nixpkgs.nixlore.dev>
In-Reply-To: <218669.patch.09966984ebbf@nixpkgs.nixlore.dev>
References: <218669@nixpkgs.nixlore.dev> <218669.patch.09966984ebbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218669#discussion_r1220225948
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/java-modules/jogl/default.nix b/pkgs/development/java-modules/jogl/default.nix
> @@ -1,6 +1,79 @@
> [...]
> +  jogl_2_4_0 =
> +    let
> +      version = "2.4.0";
> +
> +      gluegen-src = fetchgit {
> +        url = "git://jogamp.org/srv/scm/gluegen.git";
> +        rev = "v${version}";
> +        sha256 = "sha256-qQzq7v2vMFeia6gXaNHS3AbOp9HhDRgISp7P++CKErA=";

```suggestion
        hash = "sha256-qQzq7v2vMFeia6gXaNHS3AbOp9HhDRgISp7P++CKErA=";
```
