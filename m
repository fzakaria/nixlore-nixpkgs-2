From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing KDE Plasma overrides user defined defaultFonts
Date: Fri, 28 Jan 2022 10:20:59 +0000
Message-ID: <157018.c1024076527@nixpkgs.nixlore.dev>
In-Reply-To: <157018@nixpkgs.nixlore.dev>
References: <157018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157018#issuecomment-1024076527
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's more about expectations vs. reality. By default KDE does not use the fonts specified in the above configuration. But once they're set to the `serif`, `sans serif` and `monospace`, it works a expected.

I had also expected that KDE would use the fonts in `fonts.fontconfig.defaultFonts` to be honest.
