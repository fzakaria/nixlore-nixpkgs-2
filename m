From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MIDIVisualizer: Add Darwin support
Date: Sat, 31 Dec 2022 12:31:51 +0000
Message-ID: <206003.rc1059637654@nixpkgs.nixlore.dev>
In-Reply-To: <206003.rc1058508164@nixpkgs.nixlore.dev>
References: <206003@nixpkgs.nixlore.dev> <206003.rc1058508164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206003#discussion_r1059637654
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/midi-visualizer/default.nix b/pkgs/applications/audio/midi-visualizer/default.nix
> @@ -1,5 +1,24 @@
> [...]
> +, AppKit
> +, Carbon
> +, Cocoa
> +, CoreAudio
> +, CoreMIDI
> +, CoreServices
> +, Kernel
> +, ...}:

Done.
