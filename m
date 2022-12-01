From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manylinux: use libxcrypt for libcrypt.so.1
Date: Thu, 01 Dec 2022 13:11:43 +0000
Message-ID: <203464.c1333748036@nixpkgs.nixlore.dev>
In-Reply-To: <203464@nixpkgs.nixlore.dev>
References: <203464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203464#issuecomment-1333748036
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly, the main issue could be when one builds against libxcrypt and wants to run with glibc. But we do not use manylinux for that purpose.
