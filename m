From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-23.05] curl: apply patch for CVE-2023-38039
Date: Thu, 14 Sep 2023 00:09:33 +0000
Message-ID: <254962.rc1325192754@nixpkgs.nixlore.dev>
In-Reply-To: <254962.rc1325180737@nixpkgs.nixlore.dev>
References: <254962@nixpkgs.nixlore.dev> <254962.rc1325180737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254962#discussion_r1325192754
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -62,6 +62,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      # Affected versions: 7.84.0 to and including 8.1.2
>      ./CVE-2023-32001.patch
> +
> +    # Affected versions: 7.84.0 to and including 8.1.2

Ah, good old Zahlendreher. Changed the other comment above as well.
