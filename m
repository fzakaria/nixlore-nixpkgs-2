From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.49.0 -> 1.51.0
Date: Sat, 21 Jan 2023 14:10:41 +0000
Message-ID: <205395.c1399258885@nixpkgs.nixlore.dev>
In-Reply-To: <205395@nixpkgs.nixlore.dev>
References: <205395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205395#issuecomment-1399258885
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the python variant:
https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.nghttp2.x86_64-linux
and that regression also got backported to 22.11.
