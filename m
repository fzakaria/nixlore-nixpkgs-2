From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Wed, 18 Oct 2023 13:04:30 +0000
Message-ID: <255998.c1768411761@nixpkgs.nixlore.dev>
In-Reply-To: <255998@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#issuecomment-1768411761
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium @samuela @NickCao 
Tensorflow seems to build fine with this PR.
I would lean on merging this and fix the eventual bugs afterwards. Right now the situation is quite stuck as all the packages depending on TF are unusable.
If this update happens to break some packages, we can handle that in a second time, right ?
