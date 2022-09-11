From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: testVersion: no one follows the manual :(
Date: Sun, 11 Sep 2022 10:42:52 +0000
Message-ID: <190524.c1242936648@nixpkgs.nixlore.dev>
In-Reply-To: <190524@nixpkgs.nixlore.dev>
References: <190524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190524#issuecomment-1242936648
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer the `testers.` version. Inherits in a let block should only be used, when the attribute is need many times and is a common well known attribute, e.g. lib, version, ...
