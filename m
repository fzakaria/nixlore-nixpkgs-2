From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.adv_cmds: fix build with clang 16
Date: Fri, 14 Jul 2023 21:07:15 +0000
Message-ID: <243540.c1636445853@nixpkgs.nixlore.dev>
In-Reply-To: <243540@nixpkgs.nixlore.dev>
References: <243540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243540#issuecomment-1636445853
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to create a derivation that picks out msgcat.h and use it in buildInputs? It's more machinery but I like it as it's more explicit (although I am not sure how the file gets into the `gencat` directory).
