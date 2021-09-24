From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourse: use ghostscript-fonts for letter avatars
Date: Fri, 24 Sep 2021 07:46:53 +0000
Message-ID: <138823.c926419194@nixpkgs.nixlore.dev>
In-Reply-To: <138823@nixpkgs.nixlore.dev>
References: <138823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138823#issuecomment-926419194
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Optimize means running a whole slew of image optimization programs like `optipng`, `pngquant` or `jpegoptim` on the image and resizing/cropping it to the required sizes using `imagemagick`. So it definitely sounds like this would enable arbitrary command execution as the `discourse` user.
