From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu-{beta,primehack}: fix build
Date: Thu, 21 Apr 2022 11:46:19 +0000
Message-ID: <169561.c1105102197@nixpkgs.nixlore.dev>
In-Reply-To: <169561@nixpkgs.nixlore.dev>
References: <169561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169561#issuecomment-1105102197
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying the patch to master manually both build fine (on nixos-x86_64), but `nixpkgs-review` fails:
```
error: Function called without required argument "lzma" at /home/jamie/.cache/nixpkgs-review/pr-169561-3/nixpkgs/pkgs/applications/emulators/dolphin-emu/master.nix:3, did you mean "lima", "czmq" or "emma"?

```
