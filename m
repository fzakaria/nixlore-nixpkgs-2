From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/flamenco, flamenco: init at 3.5
Date: Tue, 23 Apr 2024 08:01:55 +0000
Message-ID: <260812.c2071671480@nixpkgs.nixlore.dev>
In-Reply-To: <260812@nixpkgs.nixlore.dev>
References: <260812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260812#issuecomment-2071671480
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

damn..I just stumbled over your PR. I spent some time yesterday implementing flamenco (see  https://github.com/gador/nixpkgs/tree/init-flamenco).
I had to patch the internal storage engine though (https://github.com/gador/nixpkgs/commit/21bde2b47cbb7613d49589c7293745fa8d5ca124) , because flamenco-manager always tried to store its file right next to the executable..
Did you try rendering with your pr?
