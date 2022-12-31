From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alice-tools: init at 0.12.1
Date: Sat, 31 Dec 2022 01:45:58 +0000
Message-ID: <208433.c1368143584@nixpkgs.nixlore.dev>
In-Reply-To: <208433@nixpkgs.nixlore.dev>
References: <208433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208433#issuecomment-1368143584
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm looks like the default stdenv's compiler on both Darwin architectures is also too old for Qt6, throws the same "Qt requires a C++17 compiler" error on Ofborg…

Edit: Resolved now.
