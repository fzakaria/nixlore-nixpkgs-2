From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging] gnu-efi: 3.0.11 -> 3.0.13 bump broke systemd build
Date: Thu, 26 Aug 2021 17:38:09 +0000
Message-ID: <135758.c906608779@nixpkgs.nixlore.dev>
In-Reply-To: <135758@nixpkgs.nixlore.dev>
References: <135758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135758#issuecomment-906608779
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO revert the update and feel free to push it I to the systemdv249 PR. I don't want to deal with another Systemd upgrade right now.

On 26 August 2021 19:36:45 CEST, davidak ***@***.***> wrote:
>Thanks for reporting and debugging!
>
>This seem to be backported in https://github.com/systemd/systemd-stable/pull/97 (6. April).
>
>We have systemd 247.6 from 24. March (https://github.com/systemd/systemd-stable/releases/tag/v247.6).
>
>https://github.com/NixOS/nixpkgs/blob/b819ebd7f707bf79856604506b46604e0a003d89/pkgs/os-specific/linux/systemd/default.nix#L116
>
>We would have to update at least to systemd 247.7 from May.
>
>https://github.com/systemd/systemd-stable/releases/tag/v247.7
>
>the latest 247 is 247.9
>
>https://github.com/systemd/systemd-stable/releases/tag/v247.9
>
>so, could we update systemd to a later minor version or should we revert the breaking commit?
>
>cc @andir @Mic92 @flokli 
>
>-- 
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/issues/135758#issuecomment-906607746
-- 
Sent from my Android device with K-9 Mail. Please excuse my brevity.
