From: "meatballhat" <meatballhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: ensure conf var and conf run dirs exist
Date: Thu, 21 Sep 2023 04:15:32 +0000
Message-ID: <255509.c1728738744@nixpkgs.nixlore.dev>
In-Reply-To: <255509@nixpkgs.nixlore.dev>
References: <255509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255509#issuecomment-1728738744
X-GitHub-Login: meatballhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 Do you mean that you expect `RuntimeDirectory` and `StateDirectory` to be creating these directories already, meaning the explicit `mkdir` in this patch is not needed? Because I'm not seeing that behavior 🤔
