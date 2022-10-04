From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python310Packages.openapi-core fails to build
Date: Tue, 04 Oct 2022 05:22:16 +0000
Message-ID: <194045.c1266411851@nixpkgs.nixlore.dev>
In-Reply-To: <194045@nixpkgs.nixlore.dev>
References: <194045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194045#issuecomment-1266411851
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to be caused by changes in `openapi-spec-validator` https://github.com/p1c2u/openapi-spec-validator/issues/173 https://github.com/p1c2u/openapi-core/issues/402
