From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile: postpone checks after install
Date: Wed, 11 Jan 2023 22:26:12 +0000
Message-ID: <210096.c1379564663@nixpkgs.nixlore.dev>
In-Reply-To: <210096@nixpkgs.nixlore.dev>
References: <210096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210096#issuecomment-1379564663
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is only reproducible on my machine if the sandbox is disabled. Let's see if moving the tests to passthru.tests works.
