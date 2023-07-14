From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: 1.3.0 -> 1.3.1
Date: Fri, 14 Jul 2023 11:20:01 +0000
Message-ID: <240893.c1635716312@nixpkgs.nixlore.dev>
In-Reply-To: <240893@nixpkgs.nixlore.dev>
References: <240893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240893#issuecomment-1635716312
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing which libs get linked (by `.pc`) sounds slightly risky for stable backport, but maybe it will be fine to fix up the individual packages 🤔  (often just `NIX_CFLAGS_COMPILE = "-lwebp";` I expect)
