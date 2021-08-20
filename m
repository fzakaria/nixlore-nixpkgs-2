From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] binutils: 2.35.1 -> 2.38
Date: Fri, 20 Aug 2021 06:51:38 +0000
Message-ID: <134917.c902474540@nixpkgs.nixlore.dev>
In-Reply-To: <134917@nixpkgs.nixlore.dev>
References: <134917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134917#issuecomment-902474540
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see that the 2.36.1 PR was kind of left behind.  So you want to try the relatively new 2.37 directly?  Some others [have adopted](https://repology.org/project/binutils/history) it already, so perhaps it might be safe enough.  I see nothing risky in the announcement: https://sourceware.org/pipermail/binutils/2021-July/117384.html

I reconfigured the previous jobset: https://hydra.nixos.org/jobset/nixpkgs/binutils-2.36
