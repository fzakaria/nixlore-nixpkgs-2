From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: init at 31.0.0p1
Date: Sun, 30 May 2021 21:17:06 +0000
Message-ID: <124992.c851062643@nixpkgs.nixlore.dev>
In-Reply-To: <124992@nixpkgs.nixlore.dev>
References: <124992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124992#issuecomment-851062643
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@musfay good to know. We should probably still use the bundled ones to avoid version conflicts (if they're used by the other tools) but then we should at least use `lowPrio` to avoid conflicts with the `simg2img` package or move those binaries out of `bin/`.
