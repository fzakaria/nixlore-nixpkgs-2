From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: show supported and requested platforms when check meta fails
Date: Sat, 25 Mar 2023 19:52:15 +0000
Message-ID: <213780.c1483908685@nixpkgs.nixlore.dev>
In-Reply-To: <213780@nixpkgs.nixlore.dev>
References: <213780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213780#issuecomment-1483908685
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > another issue is that not everything has a meta.platforms
> 
> Does that not fall back to platforms.linux?
> 
> Also how can ofborg succeed here? Shouldn't the above cases triggered an eval failure.

perhaps same issue as https://github.com/NixOS/nixpkgs/pull/222963 ? (throw instead of abort)
