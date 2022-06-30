From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra_unstable: 2022-06-16 -> 2022-06-30
Date: Thu, 30 Jun 2022 16:26:42 +0000
Message-ID: <179722.c1171427979@nixpkgs.nixlore.dev>
In-Reply-To: <179722@nixpkgs.nixlore.dev>
References: <179722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179722#issuecomment-1171427979
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, weird how it failed in ofborg. Let's give it another try.
> 
> @ofborg build
> 
> @ofborg test

Likely a over strict timeout, this happened too the last time: https://github.com/NixOS/nixpkgs/pull/177884
