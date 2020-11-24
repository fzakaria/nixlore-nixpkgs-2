From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxelands: 1512.00 -> 1704.00
Date: Tue, 24 Nov 2020 10:30:32 +0000
Message-ID: <104705.c732808182@nixpkgs.nixlore.dev>
In-Reply-To: <104705@nixpkgs.nixlore.dev>
References: <104705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104705#issuecomment-732808182
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps it should be marked as broken for this system?

This seems more like a issue with Irrlicht engine on aarch64 - see https://sourceforge.net/p/irrlicht/bugs/443/ (irrlich thinks the system libpng was compiled with NEON instructions support, but it seems it's not)
