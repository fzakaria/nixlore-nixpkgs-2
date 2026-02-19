From: "andsens" <andsens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: Is it possible to sign packages with cosign?
Date: Thu, 19 Feb 2026 08:46:10 +0000
Message-ID: <221031.c3925673866@nixpkgs.nixlore.dev>
In-Reply-To: <221031@nixpkgs.nixlore.dev>
References: <221031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221031#issuecomment-3925673866
X-GitHub-Login: andsens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC cosign is a _tool_ for signing, while sigstore is a centralized service that delegates trust via OIDC. One need not support the entirety of sigstore to support cosign. I would argue that this should be reopened so the (likely) rejection of sigstore support doesn't kill the effort of supporting an independent and fairly well-designed signing standard.
