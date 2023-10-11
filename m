From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustdesk: can not display any CJK characters on GNOME wayland
Date: Wed, 11 Oct 2023 01:28:10 +0000
Message-ID: <259890.c1756595573@nixpkgs.nixlore.dev>
In-Reply-To: <259890@nixpkgs.nixlore.dev>
References: <259890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259890#issuecomment-1756595573
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had `noto-fonts-cjk` installed in my system, if I remove it I get the same results as you. (I assume this is not the issue but I will mention it just in case)

After adding `noto-fonts-cjk`, it indeed solve my problem! But that's weird, it should also read CJK fonts from `noto-fonts` package (I only have `noto-fonts` on my system before to provide CJK fonts). 

Maybe we should adding `noto-fonts-cjk` as a dependency for this package?
