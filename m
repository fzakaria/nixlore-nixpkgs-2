From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to use Pipewire to replace PulseAudio?
Date: Fri, 22 May 2020 08:26:05 +0000
Message-ID: <88596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88596
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have been trying to use PipeWire as a PulseAudio replacement. Here are some things that I have tried:
1. Enabling the pipewire service, disabling the pulseaudio server. This works, outputs audio, and I can control it with qjackctl. However, this requires running every application prefixed with `pw-pulse` as they do not load the Pulse emulation libraries provided by Pipewire.
2. I tried replacing pulseaudio with pipewire in an overlay. This went poorly.

What would I need to do to run pipewire as my audio server?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88596
