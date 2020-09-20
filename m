From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Sun, 20 Sep 2020 16:53:15 +0000
Message-ID: <98316.c695809323@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-695809323
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Help will be appreciated by Meson / Gnome Gurus such as jtojnar && worldofpeace . I hope it's OK to contact you here and not in a PM or IRC, I'm just not an IRC kind of guy.

PR comments are usually better place to ask about PR anyway, people just sometimes prefer chat form (IRC or Matrix) because they find it more convenient.  But that only works when people are available at the same time :woman_shrugging: 

Yeah, `patchShebangs` is usually the proper solution, though we should check if a correct Python is selected when cross-compiling (see `pkgsCross.aarch64-multiplatform.gobject-introspection`).
