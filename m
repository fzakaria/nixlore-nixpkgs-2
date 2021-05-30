From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quintom-cursor-theme: init at 2019-10-24
Date: Sun, 30 May 2021 13:02:18 +0000
Message-ID: <124360.rc642073773@nixpkgs.nixlore.dev>
In-Reply-To: <124360.patch.b54a842529a6@nixpkgs.nixlore.dev>
References: <124360@nixpkgs.nixlore.dev> <124360.patch.b54a842529a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124360#discussion_r642073773
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/quintom-cursor-theme/default.nix b/pkgs/data/icons/quintom-cursor-theme/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenvNoCC, fetchFromGitLab, lib }:
> +  stdenvNoCC.mkDerivation {

Is there a new version of `nixpkgs-fmt` that prepends 2 spaces before a function call?
If it's not that, I'm not sure if this is a good idea. I haven't come across derivations where those spaces are present.
