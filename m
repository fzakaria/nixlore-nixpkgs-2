From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Sat, 03 Jun 2023 00:58:12 +0000
Message-ID: <234651.c1574508000@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-1574508000
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename the function to `extendMkDerivation` and `extendMkDerivationModified`, and name the `finalAttrs` builder feature "function-based attribute recursion".

Wonder if we should also change the corresponding sub-section title [`# Recursive attribute in mkDerivation`](https://nixos.org/manual/nixpkgs/stable/#mkderivation-recursive-attributes) in the Standard Environment chapter of the Nixpkgs Manual? Should we change the name of the anchor, too?
