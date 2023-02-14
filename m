From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_LibreSSL:_3.5.3_=E2=86=92_3.5.4,_3.6.1_?= =?utf-8?q?=E2=86=92_3.6.2?=
Date: Tue, 14 Feb 2023 20:26:50 +0000
Message-ID: <216202.rc1106335774@nixpkgs.nixlore.dev>
In-Reply-To: <216202.patch.b958f017b7f2@nixpkgs.nixlore.dev>
References: <216202@nixpkgs.nixlore.dev> <216202.patch.b958f017b7f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216202#discussion_r1106335774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libressl/default.nix b/pkgs/development/libraries/libressl/default.nix
> @@ -80,18 +86,34 @@ let
> [...]
> +    knownVulnerabilities = [
> +      "Support ended 2022-10-14."
> +      # The following vulnerability is originally present,
> +      # but we backport the fix below.
> +      # "https://marc.info/?l=libressl&m=167582148932407&w=2"
> +    ];
> +    patches = [
> +      (fetchpatch {

```suggestion
    ];
    patches = [
      # https://marc.info/?l=libressl&m=167582148932407&w=2
      (fetchpatch {
```
