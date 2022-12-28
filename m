From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MIDIVisualizer: Add Darwin support
Date: Wed, 28 Dec 2022 17:51:56 +0000
Message-ID: <206003.rc1058508164@nixpkgs.nixlore.dev>
In-Reply-To: <206003.patch.dba05fbc27c6@nixpkgs.nixlore.dev>
References: <206003@nixpkgs.nixlore.dev> <206003.patch.dba05fbc27c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206003#discussion_r1058508164
X-GitHub-Login: SuperSandro2000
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

```suggestion
}:
```
