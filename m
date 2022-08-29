From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: 0.11.2 -> 0.12.0
Date: Mon, 29 Aug 2022 11:49:27 +0000
Message-ID: <188701.c1230179402@nixpkgs.nixlore.dev>
In-Reply-To: <188701@nixpkgs.nixlore.dev>
References: <188701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188701#issuecomment-1230179402
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build works now.
It seems that clightning now ships with plugins that are built with rust. These should be built with `buildRustPackage`, which uses a separate fixed output drv to fetch cargo deps.
