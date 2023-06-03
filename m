From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding a frp client and server module with a test
Date: Sat, 03 Jun 2023 08:02:16 +0000
Message-ID: <235419.r1459053140@nixpkgs.nixlore.dev>
In-Reply-To: <235419@nixpkgs.nixlore.dev>
References: <235419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235419#pullrequestreview-1459053140
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the config file contains sensitive info like password, it would be good to not store plain sensitive info into the nix store.  You may grep `LoadCredential` in the Nixpkgs for some examples.  Another worse but easier to implement way is to use `envsubst`.
