From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] cargo/hooks: allow hooks to be disabled
Date: Mon, 08 Mar 2021 18:13:22 +0000
Message-ID: <114716.c792963481@nixpkgs.nixlore.dev>
In-Reply-To: <114716@nixpkgs.nixlore.dev>
References: <114716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114716#issuecomment-792963481
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is why in my opinion we should not use generic phases such as `buildPhase` and `configurePhase` but instead have hooks  provide their own phases. Unfortunately, we have to at least disable `buildPhase` and so on because `stdenv.mkDerivation` has them as default.
