From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libhelium
Date: Thu, 24 Aug 2023 08:40:53 +0000
Message-ID: <250997.c1691261292@nixpkgs.nixlore.dev>
In-Reply-To: <250997@nixpkgs.nixlore.dev>
References: <250997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250997#issuecomment-1691261292
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> issues related to wrap

Ugh, this can probably be reported to upstream as downloading wrap-based subprojects won't be possible in sandbox. As a temporarily hack, I wonder if it is possible to patch the meson.build to use a hardcoded absolute path for now, like `@theme@/share/themes/Helium/gtk-4.0/gtk.css` (then substitute the `@theme@` using e.g. `substituteAll`)
