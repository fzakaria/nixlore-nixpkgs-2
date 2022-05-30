From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "cln: fix build on darwin"
Date: Mon, 30 May 2022 20:59:41 +0000
Message-ID: <175027.c1141473659@nixpkgs.nixlore.dev>
In-Reply-To: <175027@nixpkgs.nixlore.dev>
References: <175027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175027#issuecomment-1141473659
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. This breaks `aarch64-darwin` again, specifically transitive packages such as `cvc4`.
