From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap: make sources a non-tarballs.nixos.org FOD
Date: Mon, 19 Jun 2023 03:25:05 +0000
Message-ID: <238357.r1485331932@nixpkgs.nixlore.dev>
In-Reply-To: <238357@nixpkgs.nixlore.dev>
References: <238357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238357#pullrequestreview-1485331932
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is awesome! Super creative way of solving the bootstrap sources issue! 😍 

Have you got a method to validate that this won't have infinite recursion once we integrate into the `bootstrap-tools` dependency chain? I'm not sure how to test that
