From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: irssi 1.4.1 fails to build on darwin arm64
Date: Mon, 11 Jul 2022 12:08:19 +0000
Message-ID: <180308.c1180330076@nixpkgs.nixlore.dev>
In-Reply-To: <180308@nixpkgs.nixlore.dev>
References: <180308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180308#issuecomment-1180330076
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as far as I understand the C standard, explicit initialisation to zero is not required for static variables?

Yes. It is unrelated to C standard. It was an attempt to become compatible with Fortran code. See https://maskray.me/blog/2022-02-06-all-about-common-symbols.
