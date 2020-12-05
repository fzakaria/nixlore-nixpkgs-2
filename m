From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mesa: 20.2.4 -> 20.3.1
Date: Sat, 05 Dec 2020 12:35:04 +0000
Message-ID: <105817.c739245254@nixpkgs.nixlore.dev>
In-Reply-To: <105817@nixpkgs.nixlore.dev>
References: <105817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105817#issuecomment-739245254
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alapshin I wasn't aware of that, thanks! IIRC upstream CI mainly uses LLVM 9 but Arch already uses LLVM 11 so I think it should be fine to switch to `llvmPackages_latest` to avoid such issues in the future.
