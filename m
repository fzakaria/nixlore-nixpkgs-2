From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: make `either` expose submodules
Date: Thu, 29 Dec 2022 20:17:22 +0000
Message-ID: <208227.c1367566446@nixpkgs.nixlore.dev>
In-Reply-To: <208227@nixpkgs.nixlore.dev>
References: <208227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208227#issuecomment-1367566446
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll probably want to split this PR in half: introduce `types.recursive` first to give external projects (at least home-manager) time to fix their recursive types, then do the `either` change?
