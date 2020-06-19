From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defaultGemConfig.mathematical: fix cross compilation
Date: Fri, 19 Jun 2020 09:10:50 +0000
Message-ID: <91077.c646527093@nixpkgs.nixlore.dev>
In-Reply-To: <91077@nixpkgs.nixlore.dev>
References: <91077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91077#issuecomment-646527093
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest also passing `strictDeps = true;` as that helps determining whether the deps are in the right place.
