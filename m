From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.passlib: disable native support test on darwin
Date: Fri, 21 Oct 2022 20:25:33 +0000
Message-ID: <197077.c1287402108@nixpkgs.nixlore.dev>
In-Reply-To: <197077@nixpkgs.nixlore.dev>
References: <197077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197077#issuecomment-1287402108
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typical modern systems don't have the support, I think.  At least I expect our libxcrypt on darwin is currently a little unusual (but sounds fine for improved cross-platform consistency).   https://github.com/NixOS/nixpkgs/pull/181764#issuecomment-1285996448
