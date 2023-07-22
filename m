From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.cnvkit: Change to use pytest and build on current master
Date: Sat, 22 Jul 2023 07:25:17 +0000
Message-ID: <231118.c1646514877@nixpkgs.nixlore.dev>
In-Reply-To: <231118@nixpkgs.nixlore.dev>
References: <231118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231118#issuecomment-1646514877
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right. The version of torch is not relevant.
I could see from the code that the graph generation is suspect, but I don't know why it fails only on NixOS.
I have confirmed that this test passes with darwin.
