From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dot-http: remove at 0.2.0
Date: Sat, 26 Nov 2022 13:22:07 +0000
Message-ID: <203055.c1328045761@nixpkgs.nixlore.dev>
In-Reply-To: <203055@nixpkgs.nixlore.dev>
References: <203055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203055#issuecomment-1328045761
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be a bug in reqwest misinterpreting the meaning of localhost. Anyway this project seems effectively abandoned, what about dropping it in favor of https://github.com/Orange-OpenSource/hurl and friends? Also it blocks us from dropping openssl_1_1.
