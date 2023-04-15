From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 86Box: init at 3.11
Date: Sat, 15 Apr 2023 20:07:56 +0000
Message-ID: <224564.rc1167632120@nixpkgs.nixlore.dev>
In-Reply-To: <224564.patch.28288bfb69cb@nixpkgs.nixlore.dev>
References: <224564@nixpkgs.nixlore.dev> <224564.patch.28288bfb69cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224564#discussion_r1167632120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +, enableDynarec ? with stdenv; isx86_32 || isx86_64 || isAarch64 || isAarch32
> +, enableNewDynarec ? with stdenv; enableDynarec && (isAarch64 || isAarch32)
> +, enableFluidsynth ? true
> +, enableRtMidi ? true
> +, enableVncRenderer ? false
> +, enableMinitrace ? false
> +, enableGdbStub ? false
> +, unfreeEnableDiscord ? false

Do we really need all of this option?
