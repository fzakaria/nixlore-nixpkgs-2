From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PANGO - Some fonts don't work on nixos 22.11
Date: Sun, 07 May 2023 16:57:35 +0000
Message-ID: <229585.c1537492590@nixpkgs.nixlore.dev>
In-Reply-To: <229585@nixpkgs.nixlore.dev>
References: <229585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229585#issuecomment-1537492590
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now tried mononoki as the default font for a while on some 22.11 without issues.  I had to run `fc-cache -fr` to get it to appear among font choices (in `xfce4-appearance-settings`).
