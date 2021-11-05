From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] More GNOME updates
Date: Fri, 05 Nov 2021 06:49:17 +0000
Message-ID: <142731.c961663527@nixpkgs.nixlore.dev>
In-Reply-To: <142731@nixpkgs.nixlore.dev>
References: <142731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142731#issuecomment-961663527
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd hope that would be OK, if the ELFs don't e.g. end up depending on libstdc++ (as reported by `ldd ./result/lib/*.so`).
