From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Kernel updates for 2022-12-02
Date: Fri, 02 Dec 2022 20:31:39 +0000
Message-ID: <204169.c1335814100@nixpkgs.nixlore.dev>
In-Reply-To: <204169@nixpkgs.nixlore.dev>
References: <204169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204169#issuecomment-1335814100
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`linux_6_0` won't configure.  We select `X86_AMD_PSTATE m` but that's not an accepted option (anymore?)
