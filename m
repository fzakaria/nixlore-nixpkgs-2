From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd Stage 1 includes unnecessary fsPackages
Date: Wed, 16 Nov 2022 17:56:18 +0000
Message-ID: <201519.c1317427727@nixpkgs.nixlore.dev>
In-Reply-To: <201519@nixpkgs.nixlore.dev>
References: <201519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201519#issuecomment-1317427727
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LunNova But that's not initrd. That's stage 2. Your /boot partition shouldn't be checked or mounted in initrd.
