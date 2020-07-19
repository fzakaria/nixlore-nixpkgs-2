From: "mothsART" <mothsART@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gSpeech: 0.9.2 -> 0.10.1
Date: Sun, 19 Jul 2020 13:16:02 +0000
Message-ID: <91718.c660642384@nixpkgs.nixlore.dev>
In-Reply-To: <91718@nixpkgs.nixlore.dev>
References: <91718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91718#issuecomment-660642384
X-GitHub-Login: mothsART
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak : gspeech works for me well with` nix-shell -p nixpkgs-review --run "nixpkgs-review pr 91718"` :
1. gspeech launched on gnome-shell and unity
2. `gspeech-cli -i "mon chat s'appelle maurice"` product a gspeech.wav as expected and the content is consistent.

gspeech launch on systray : appindicator firstly and gtk StatusIcon on fallback.
appindicator seems to be the better case to future and my usage.
There are still cases where the use of the statusicon does not work well.
I will try to launch gspeech in an VM with Pantheon.

In all cases, the concern comes from the application code and not from the packaging.

thanks for feedback.
