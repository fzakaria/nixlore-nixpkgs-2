From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-dns: 3.1.1 -> 3.1.2
Date: Wed, 08 Sep 2021 14:49:17 +0000
Message-ID: <137106.rc704495771@nixpkgs.nixlore.dev>
In-Reply-To: <137106.patch.12c40d9972f6@nixpkgs.nixlore.dev>
References: <137106@nixpkgs.nixlore.dev> <137106.patch.12c40d9972f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137106#discussion_r704495771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/knot-dns/default.nix b/pkgs/servers/dns/knot-dns/default.nix
> @@ -26,11 +26,6 @@ stdenv.mkDerivation rec {
>      # They are later created from NixOS itself.
>      ./dont-create-run-time-dirs.patch
>      ./runtime-deps.patch
> -    # rename task_t to worker_task_t to fix redefinition issues on (aach64-)darwin
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
