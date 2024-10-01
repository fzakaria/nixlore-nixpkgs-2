From: "vendion" <vendion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch on unstable
Date: Tue, 01 Oct 2024 12:15:25 +0000
Message-ID: <238101.c2385620014@nixpkgs.nixlore.dev>
In-Reply-To: <238101@nixpkgs.nixlore.dev>
References: <238101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238101#issuecomment-2385620014
X-GitHub-Login: vendion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into a similar problem, for me of the workarounds suggested here they sometimes work, but it is so inconsistent I can't be certain.

Workarounds I tried:
1. Launching steam with `steam -vgui`
2. Launching steam with `steam --reset`
3. Removing `$HOME/.cache/nvidia/GLCache` directory, then launching steam.
4. Launching steam with `steam -no-cef-sandbox`
5. Overriding the steam package as suggested in https://github.com/NixOS/nixpkgs/issues/238101#issuecomment-1627838797

Log:

[steam.txt](https://github.com/user-attachments/files/17209052/steam.txt)
