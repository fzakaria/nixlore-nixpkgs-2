From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] click: 0.4.2 -> 0.6.2
Date: Tue, 15 Aug 2023 12:56:49 +0000
Message-ID: <249314.c1678889056@nixpkgs.nixlore.dev>
In-Reply-To: <249314@nixpkgs.nixlore.dev>
References: <249314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249314#issuecomment-1678889056
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently this does not build on linux. Can you add openssl and pkg-config dependencies ( and also meta.mainProgram ) like shown here https://github.com/nagy/nixpkgs/commit/2426f91dc3a4c50de582e87fec60f946d14f49b6 ?
