From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.python-keycloak: 0.27.0 -> 2.6.0
Date: Wed, 26 Oct 2022 13:51:21 +0000
Message-ID: <197892.c1292084475@nixpkgs.nixlore.dev>
In-Reply-To: <197892@nixpkgs.nixlore.dev>
References: <197892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197892#issuecomment-1292084475
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I am not up to date on best practices here and just quickly upped the version. I've applied your suggestions and added  missing dependencies.
Tests are now disabled because they are integration tests against a running KEYCLOAK_HOST.
