From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable `config.strictDepsByDefault = true` by default
Date: Mon, 15 Jan 2024 20:56:56 +0000
Message-ID: <178468.c1892756805@nixpkgs.nixlore.dev>
In-Reply-To: <178468@nixpkgs.nixlore.dev>
References: <178468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178468#issuecomment-1892756805
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since nobody mentioned this before, we should only do this for Nixpkgs, not third-parties, at least not without a proper warning first. Otherwise we break package builds for thousands of users.
