From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchzip: cleanup and improve metrics
Date: Tue, 08 Aug 2023 09:38:13 +0000
Message-ID: <247527.c1669269777@nixpkgs.nixlore.dev>
In-Reply-To: <247527@nixpkgs.nixlore.dev>
References: <247527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247527#issuecomment-1669269777
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs

> .. although the eval performance report shows only ~0.1% improvement on any metric other than cpu time (which is a very noisy metric)...

Yes, this whole thing was a bit disheartening for me. Changes that make huge improvements to local eval produce negative results on OfBorg and vice versa.
