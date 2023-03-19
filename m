From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mongodb-4_2: 4.2.19 -> 4.2.24
Date: Sun, 19 Mar 2023 18:24:08 +0000
Message-ID: <222045.c1475353553@nixpkgs.nixlore.dev>
In-Reply-To: <222045@nixpkgs.nixlore.dev>
References: <222045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222045#issuecomment-1475353553
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the [supported platforms list](https://www.mongodb.com/docs/manual/administration/production-notes/#supported-platforms) only 6.0 and up works on M1 machines.

Do you think `broken = (versionOlder version "6.0" && stdenv.system == "aarch64-darwin");` would do the trick, @Atemu?
