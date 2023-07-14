From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-07-06
Date: Fri, 14 Jul 2023 16:15:07 +0000
Message-ID: <241951.c1636080478@nixpkgs.nixlore.dev>
In-Reply-To: <241951@nixpkgs.nixlore.dev>
References: <241951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241951#issuecomment-1636080478
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's possible that RAM consumption during linking could increase a lot on x86_64-darwin, that might explain why nodejs is [failing repeatedly](https://hydra.nixos.org/build/227395876#tabs-buildsteps) on Hydra now.
