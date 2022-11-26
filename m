From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [bottles (2022.10.14.1)] error when creating a bottle
Date: Sat, 26 Nov 2022 15:09:13 +0000
Message-ID: <203051.c1328063120@nixpkgs.nixlore.dev>
In-Reply-To: <203051@nixpkgs.nixlore.dev>
References: <203051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203051#issuecomment-1328063120
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be fixed in #202265 (I don't reproduce it there).
(I think it's caused by the fact I [forgot a comma](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/bottles/vulkan_icd.patch))
