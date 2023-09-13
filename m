From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2023-4863 (libwebp heap buffer overflow) tracking
Date: Wed, 13 Sep 2023 08:22:06 +0000
Message-ID: <254798.c1717168662@nixpkgs.nixlore.dev>
In-Reply-To: <254798@nixpkgs.nixlore.dev>
References: <254798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254798#issuecomment-1717168662
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> libreoffice sources file lists a libwebp-1.3.0.tar.gz (or libwebp-1.2.4.tar.gz for libreoffice-still)

There's also `++ optionals (lib.versionAtLeast (lib.versions.majorMinor version) "7.4") [ libwebp ];` and I can't seem to find the vendored code by grepping for strings in the binaries. Would need further checking, but I'm tempted to say libreoffice is fine?
