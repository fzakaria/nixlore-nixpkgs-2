From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coder: 0.12.5 -> 0.13.1
Date: Sat, 03 Dec 2022 10:06:03 +0000
Message-ID: <204244.rc1038758446@nixpkgs.nixlore.dev>
In-Reply-To: <204244.rc1038743437@nixpkgs.nixlore.dev>
References: <204244@nixpkgs.nixlore.dev> <204244.rc1038743437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204244#discussion_r1038758446
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/coder/default.nix b/pkgs/development/tools/coder/default.nix
> @@ -5,7 +5,7 @@
>  }:
>  buildGoModule rec {
>    pname = "coder";
> -  version = "0.12.5";
> +  version = "0.13.1";

```diff
index e80fd5d3518..f14f2440d43 100644
--- a/pkgs/development/tools/coder/default.nix
+++ b/pkgs/development/tools/coder/default.nix
@@ -11,13 +11,13 @@ buildGoModule rec {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-tPpWj2MV2LLIOGq+RTpHpLozgqv7gBgYD3jjehRXOvk=";
+    hash = "sha256-85eH3gKn1khMiksA/kL+fHt1WiaOzVntYCiL1PR/0Cg=";
   };

   # integration tests require network access
   doCheck = false;

-  vendorHash = "sha256-3SStGCDpo+AS4PM9mbXM0EjsJ/3CVFQyb/NRK9RSZ3A=";
+  vendorHash = "sha256-tdqqGM2b8un4BFtvRJsmiIGdb1AOKP8XxcgGg2DilXA=";

   nativeBuildInputs = [ installShellFiles ];

```
