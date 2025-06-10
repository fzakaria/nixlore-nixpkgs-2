From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Tue, 10 Jun 2025 19:47:12 +0000
Message-ID: <122608.c2960409879@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#issuecomment-2960409879
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adrian-gierakowski can you please provide an example for "split_every"? The tests do not cover them. I have the situation that putting 1 path per layer is not sufficient, to cover the other 2000 paths which end up in the last layer. I would imagine that "split_every 5" would split the layers into 5 paths per layer
