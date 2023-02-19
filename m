From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-render-docs: add more options format converters
Date: Sun, 19 Feb 2023 19:53:31 +0000
Message-ID: <214709.c1436077448@nixpkgs.nixlore.dev>
In-Reply-To: <214709@nixpkgs.nixlore.dev>
References: <214709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214709#issuecomment-1436077448
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

frozendict 2.3.5 apparently ship with broken or incompatible pyi files, so the tests failed on ofborg. luckily we don't actually *need* frozendict if we trust mypy enough, so we just dropped the entire dependency.
