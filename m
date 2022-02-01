From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubescape: 2.0.143 -> 2.0.144
Date: Tue, 01 Feb 2022 08:35:24 +0000
Message-ID: <157439.c1026593550@nixpkgs.nixlore.dev>
In-Reply-To: <157439@nixpkgs.nixlore.dev>
References: <157439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157439#issuecomment-1026593550
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't see this PR was open, I switched it go 1.17 and updated the vendor hash in https://github.com/NixOS/nixpkgs/commit/8aa6024e7b6f2a37369198d0a61595e783ec993e.

The modules didn't change between 143 and 144 but I'll make sure it still builds.

@ofborg build kubescape
