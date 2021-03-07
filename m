From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/anbox: use mainline drivers when available
Date: Sun, 07 Mar 2021 10:22:38 +0000
Message-ID: <102341.c792252458@nixpkgs.nixlore.dev>
In-Reply-To: <102341@nixpkgs.nixlore.dev>
References: <102341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102341#issuecomment-792252458
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the zen kernel doesn't ship the patches anymore.

You shouldn't need any special patches though, we could just build anbox/android support into our regular kernels. When I tested this back in december, anbox simply worked after mounting the binderfs IIRC.  
The zen patches were for building the android stuff as a module instead of baking it in AFAICT.
