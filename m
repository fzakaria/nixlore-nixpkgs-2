From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Sat, 11 Jun 2022 20:09:20 +0000
Message-ID: <168826.c1152990801@nixpkgs.nixlore.dev>
In-Reply-To: <168826@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#issuecomment-1152990801
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>There is an [upcoming upstream patch](https://lore.kernel.org/all/CADWks+YJm8bi+KPXYTvQ3JrriDW2dcdxfSZ2O5J0vfhfC654Tw@mail.gmail.com/) to linux-firmware for this though - so not sure if it is worth it getting a package for this firmware into nixpkgs (or patching linux-firmware ourselves).

Considering how niche this is already, we probably shouldn't include any specializations such as that yet. If this were more widely used then it would be justified, but in this case, let's wait for upstream.
