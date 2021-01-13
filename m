From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Introduce environment variable GO_NO_VENDOR_CHECKS to relax go vendor checks
Date: Wed, 13 Jan 2021 00:41:39 +0000
Message-ID: <109127.c759127223@nixpkgs.nixlore.dev>
In-Reply-To: <109127@nixpkgs.nixlore.dev>
References: <109127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109127#issuecomment-759127223
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 The general structure is trivially generated, the problem is that modules.txt requires a lot of extra data we don't have inside the sandbox like where replace directives are pointing to and such, and some of these potentially require networking to figure out.
