From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtwebkit: Mark known vulnerable
Date: Sun, 20 Nov 2022 09:00:54 +0000
Message-ID: <201028.c1321074318@nixpkgs.nixlore.dev>
In-Reply-To: <201028@nixpkgs.nixlore.dev>
References: <201028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201028#issuecomment-1321074318
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that qtwebengine currently depends on long-vulnerable python2, so it would also get dropped "soon", e.g. by PR https://github.com/NixOS/nixpkgs/pull/201859
