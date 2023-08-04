From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [staging-next] Fix perlPackages breakage (2)
Date: Fri, 04 Aug 2023 06:04:51 +0000
Message-ID: <246981.c1665060887@nixpkgs.nixlore.dev>
In-Reply-To: <246981@nixpkgs.nixlore.dev>
References: <246981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246981#issuecomment-1665060887
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diffs look OK at a glance. Packages build for me on x86_64-linux and they failed on Hydra. (except for `.Test2Suite`; I presume its upgrade was needed for some of the fixes)
