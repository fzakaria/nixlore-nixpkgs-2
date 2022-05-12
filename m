From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] burpsuite-pro: init at 2022.3.4
Date: Thu, 12 May 2022 14:21:54 +0000
Message-ID: <168414.c1125057981@nixpkgs.nixlore.dev>
In-Reply-To: <168414@nixpkgs.nixlore.dev>
References: <168414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168414#issuecomment-1125057981
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't that also entail the renaming/restructuring of burpsuite-community?

Yup. Didn't think about that. New theoretical) commits:
- `maintainers: add madonius`
- `burpsuite: 2021.12.1 -> 2022.03.04` as is, except also merge the first line from https://github.com/NixOS/nixpkgs/pull/168414/commits/367f34e2182391da9f7508c86977141afceff340 into it
-  `burpsuite-pro: init at 2022.3.4` merge the remaining line from https://github.com/NixOS/nixpkgs/pull/168414/commits/367f34e2182391da9f7508c86977141afceff340
