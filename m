From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes: 1.18.8 -> 1.19.1
Date: Fri, 28 Aug 2020 11:58:36 +0000
Message-ID: <96446.c682485791@nixpkgs.nixlore.dev>
In-Reply-To: <96446@nixpkgs.nixlore.dev>
References: <96446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96446#issuecomment-682485791
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **Note:** Golang v1.15 common name deprecation (https://golang.org/doc/go1.15#commonname , see also: [kubernetes/kubernetes#93264](https://github.com/kubernetes/kubernetes/pull/93264)) breaks easyCerts and hence the Kubernetes tests are now broken as well. We need to fix easyCerts and we need at least a 20.09 release note about this, since it might break clusters with custom PKI-setups.
> 
> I know that this is more a Go 1.15 thing than a Kubernetes thing, but I think it would be good to have the k8s tests passing, before merging this. I won't have time over the weekend, but will look into it first thing next week if no one beats me to it.

I agree :+1:
