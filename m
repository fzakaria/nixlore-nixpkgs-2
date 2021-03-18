From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfk8s: 0.1.0 -> 0.1.2
Date: Thu, 18 Mar 2021 22:46:30 +0000
Message-ID: <116765.c802361420@nixpkgs.nixlore.dev>
In-Reply-To: <116765@nixpkgs.nixlore.dev>
References: <116765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116765#issuecomment-802361420
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tfk8s` works in aarch64. 

The CI error seems related to DNS/network:
`dial tcp: lookup sum.golang.org: Temporary failure in name resolution`

I'm trying to get my RockPro64 (aarch64 board) to work with NixOS latest, which is broken [still debugging]. So I haven't tested tfk8s in aarch64 this time (I did previous time). But I expect it will work. My guess is this is a DNS/network problem as the error suggests.

Edit: Something seems wrong. Will investigate when aarch64 hardware is available.
