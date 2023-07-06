From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: add openssl to fhsenv
Date: Thu, 06 Jul 2023 05:38:08 +0000
Message-ID: <241784.c1623021176@nixpkgs.nixlore.dev>
In-Reply-To: <241784@nixpkgs.nixlore.dev>
References: <241784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241784#issuecomment-1623021176
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replacing `openssl_1_1` with `openssl` was tested (unfortunately this wasn't specified in the pull request, it was done on Matrix) for the previous pull request, it didn't work, which is why the dependency was removed entirely. Move this under another section, and I think it would make sense to remove other Loop Hero dependencies, but I have no idea if other games aren't using those (probably not?).

I don't really use NixOS anymore (outside of a server I have), so I don't think I can realistically test this anymore.
