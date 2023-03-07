From: "berberman" <berberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc: remove reference to warp
Date: Tue, 07 Mar 2023 19:42:52 +0000
Message-ID: <219931.c1458729971@nixpkgs.nixlore.dev>
In-Reply-To: <219931@nixpkgs.nixlore.dev>
References: <219931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219931#issuecomment-1458729971
X-GitHub-Login: berberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is great, but did you get any indication whether this breaks some functionality of pandoc?

Haskell library `wrap` drives `pandoc-server`, and I tested it works fine.
