From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-loki: 1.6.1 -> 2.0.0
Date: Fri, 30 Oct 2020 16:34:41 +0000
Message-ID: <101986.c719659495@nixpkgs.nixlore.dev>
In-Reply-To: <101986@nixpkgs.nixlore.dev>
References: <101986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101986#issuecomment-719659495
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 07:14 30.10.20, WilliButz wrote:
> @WilliButz approved this pull request.
> 
> I think disabling the check phase on Darwin is ok, though I am not familiar enough with that ecosystem to know what the optimal solution would be. Otherwise LGTM :+1: 

One more solution: Ask upstream if they suppor Darwin at all. If they do
not we can just remove it from platforms.
