From: "Tomahna" <Tomahna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bloop: 1.3.4 -> 1.4.3
Date: Sat, 11 Jul 2020 09:42:44 +0000
Message-ID: <91758.c657027233@nixpkgs.nixlore.dev>
In-Reply-To: <91758@nixpkgs.nixlore.dev>
References: <91758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91758#issuecomment-657027233
X-GitHub-Login: Tomahna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ludovicc,

I've adapted the derivation to be able to fetch correct binaries on darwin. Unfortunately I do not have a mac to test it.

Could you give it a try ? You would have to provide the correct sha256 for darwin (line 56). I've not been able to figure out how nixos computes the recursive sha256 yet. (Or to find out how to test it for another platform).
