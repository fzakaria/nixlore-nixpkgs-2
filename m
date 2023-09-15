From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rstudio 2023 09 0 463
Date: Fri, 15 Sep 2023 02:13:35 +0000
Message-ID: <252047.c1720389581@nixpkgs.nixlore.dev>
In-Reply-To: <252047@nixpkgs.nixlore.dev>
References: <252047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252047#issuecomment-1720389581
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to confirm that quarto knitting and visual mode work in this build - both server and application modes. Neither worked for me when I tried this branch. I'll give it another try soon. Thanks, @Kupac for taking this further.

RStudio only supports R 4.3 as of [2023.03+ versions](https://posit.co/blog/rstudio-2023-03-0-whats-new/), so this upgrade really needs some attention.
