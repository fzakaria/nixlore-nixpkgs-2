From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive: overrideTeXConfig/withPackages
Date: Sun, 01 Oct 2023 23:52:41 +0000
Message-ID: <250805.c1742244157@nixpkgs.nixlore.dev>
In-Reply-To: <250805@nixpkgs.nixlore.dev>
References: <250805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250805#issuecomment-1742244157
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now with better documentation (including upgrade examples) https://github.com/NixOS/nixpkgs/blob/dd116774e4e9fe3a103c1284dc588ab34ada854e/doc/languages-frameworks/texlive.section.md
and virtually 100% backward compatibility (now `withPackages` can cope with old style `passthru.pkgs` TeX packages).

Note: we could start by merging the first commits only, to do more testing, then merge documentation & top level changes when ready. Writing the documentation was mainly an exercise to spot the remaining backward compatibility issues.
