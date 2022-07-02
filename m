From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdigger: 1.2.0 -> 1.2.1
Date: Sat, 02 Jul 2022 12:15:59 +0000
Message-ID: <179347.rc912356942@nixpkgs.nixlore.dev>
In-Reply-To: <179347.patch.383ee3c19435@nixpkgs.nixlore.dev>
References: <179347@nixpkgs.nixlore.dev> <179347.patch.383ee3c19435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179347#discussion_r912356942
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/kdigger/default.nix b/pkgs/tools/security/kdigger/default.nix
> @@ -26,17 +26,11 @@ buildGoModule rec {
>    };
>    vendorSha256 = "sha256-3vn3MsE/4lBw89wgYgzm0RuJJ5RQTkgS6O74PpfFcUk=";
>  
> -  patches = [
> -    (fetchpatch {

Will be nice to also remove the unused `fetchpatch` from args.
