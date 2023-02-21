From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: allow disabling default tlsConfig
Date: Tue, 21 Feb 2023 15:51:58 +0000
Message-ID: <142787.c1438713373@nixpkgs.nixlore.dev>
In-Reply-To: <142787@nixpkgs.nixlore.dev>
References: <142787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142787#issuecomment-1438713373
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can see the default TLS directives got removed in https://github.com/NixOS/nixpkgs/pull/147973, so this issue can be closed.

Also if you need to globally enable local certs, you can use `services.caddy.globalConfig = "local_certs";`.
