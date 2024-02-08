From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sfxr and sfxr-qt segfault when the gui is run
Date: Thu, 08 Feb 2024 20:53:22 +0000
Message-ID: <165010.c1934915983@nixpkgs.nixlore.dev>
In-Reply-To: <165010@nixpkgs.nixlore.dev>
References: <165010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165010#issuecomment-1934915983
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like @jwrdegoede [found the issue](https://src.fedoraproject.org/rpms/sfxr/blob/rawhide/f/sfxr-sdl-gcc8x.patch) (thanks!). I'll apply that patch tomorrow.

---

@camtauxe please open another issue for the sfxr-qt theming issue
