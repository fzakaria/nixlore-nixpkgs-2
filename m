From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Sun, 13 Dec 2026 22:49:06 +0000
Message-ID: <547171.c7681988814@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#issuecomment-7681988814
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the Vars initiative and the fileSecrets contract overlap. They do both talk about secrets of course but in my understanding, Vars takes care of how to generate secrets while the contract takes care of how a service can ask for a secret. (I had posted a similar comment earlier https://github.com/NixOS/nixpkgs/pull/495303#issuecomment-5172550729). In the fileSecrets contract's point of view, Vars would be a provider, like sops-nix or agenix.
