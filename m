From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix kubebuilder
Date: Sat, 07 Aug 2021 18:15:43 +0000
Message-ID: <132903.c894688486@nixpkgs.nixlore.dev>
In-Reply-To: <132903@nixpkgs.nixlore.dev>
References: <132903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132903#issuecomment-894688486
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed that create-api complained about not being able to execute make (even with nix-shell -p gnumake).

I can check. I also wonder if we should probably provide `controller-tools` for codegen. If you think is fine I can contribute the derivation.
