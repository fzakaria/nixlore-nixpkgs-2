From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Rstudio 2023.06.1+524
Date: Tue, 25 Jul 2023 20:39:58 +0000
Message-ID: <245269.c1650527084@nixpkgs.nixlore.dev>
In-Reply-To: <245269@nixpkgs.nixlore.dev>
References: <245269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245269#issuecomment-1650527084
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @jbedo  - I pulled your patch into this PR, and it's getting a bit further. The build fails in the panmirror stage when yarn attempts to download dependencies. I imagine we need to update the yarndeps.nix and yarn.lock files. Could anyone point me to the documentation on how to do that?
