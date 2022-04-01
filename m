From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Stdenv overhaul `broken` flag
Date: Fri, 01 Apr 2022 07:34:05 +0000
Message-ID: <140325.c1085535098@nixpkgs.nixlore.dev>
In-Reply-To: <140325@nixpkgs.nixlore.dev>
References: <140325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140325#issuecomment-1085535098
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think @Infinisil's idea is good, mainly the notion of elevating build/run time errors to evaluation errors.

Main objection: It is _exactly one error_ that makes a package unusable. I think it would be an unnecessary complication to model multiple problems. I'm all for strong types, but since build errors are fundamentally people problems (someone has to investigate and fix code), it seems that distinguishing fixable from unfixable problems and presenting a string with some explanation should suffice.
