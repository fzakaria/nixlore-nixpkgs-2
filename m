From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 2.5.1 -> 2.5.2
Date: Fri, 11 Nov 2022 15:17:41 +0000
Message-ID: <200184.c1311811697@nixpkgs.nixlore.dev>
In-Reply-To: <200184@nixpkgs.nixlore.dev>
References: <200184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200184#issuecomment-1311811697
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ofborg build argocd
> 
> There is hash mismatch in darwin, maybe we want to investigate why that happened and probably use [`proxyVendor`](https://nixos.org/manual/nixpkgs/unstable/#ssec-language-go)

I have tried in https://github.com/NixOS/nixpkgs/pull/199137 but it break the entire build.

Any sugestion besides proxyVendor?
