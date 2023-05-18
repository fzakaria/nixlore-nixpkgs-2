From: "olafklingt" <olafklingt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faust: 2.54.9 -> 2.59.6
Date: Thu, 18 May 2023 00:07:18 +0000
Message-ID: <231700.c1552235307@nixpkgs.nixlore.dev>
In-Reply-To: <231700@nixpkgs.nixlore.dev>
References: <231700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231700#issuecomment-1552235307
X-GitHub-Login: olafklingt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on nixos x86_64 nixpkgs-review failed in `faustStk` i am not sure how it is related to your patch. But it seems that it duplicates parts of Faust. https://github.com/NixOS/nixpkgs/blob/8fcd9a317391dffeb4475f2f8810fd2b7c217ba4/pkgs/applications/audio/faustStk/default.nix#L4 also provides `faustPhysicalModeling` but with a spelling mistake `faustPhhysicalModeling`.
