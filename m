From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-cjk: add missing serif font
Date: Thu, 20 Jan 2022 18:21:29 +0000
Message-ID: <145767.c1017792752@nixpkgs.nixlore.dev>
In-Reply-To: <145767@nixpkgs.nixlore.dev>
References: <145767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145767#issuecomment-1017792752
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linked issue reads more like Qt not supporting features exclusive to variable fonts rather than refusing to render them at all. Variable fonts rendered without issue on Kate, a Qt editor, so I think it's unlikely to be a Qt problem.

After some experimentation, I did find an issue with a couple of GTK apps. These apps displayed tofus for the Noto CJK fonts except for the "ExtraLight" variants, which is kind of baffling since render properly on the GNOME Font Viewer.

Since it's getting quite late in my timezone, I'll work on switching to a non-variable font tomorrow.
