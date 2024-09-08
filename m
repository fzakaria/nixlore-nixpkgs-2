From: "claes" <claes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kodi on flatpak show the wrong localtime
Date: Sun, 08 Sep 2024 08:15:07 +0000
Message-ID: <238386.c2336593039@nixpkgs.nixlore.dev>
In-Reply-To: <238386@nixpkgs.nixlore.dev>
References: <238386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238386#issuecomment-2336593039
X-GitHub-Login: claes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is troubling me too. When I enter bash using 
`flatpak enter $(pidof kodi.bin) bash`
I see that TZDIR is set to /etc/zoneinfo and this directory does not exist within this shell session (within the sandbox)
