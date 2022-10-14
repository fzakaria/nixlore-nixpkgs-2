From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] mysql57: drop
Date: Fri, 14 Oct 2022 09:15:28 +0000
Message-ID: <195644.c1278723732@nixpkgs.nixlore.dev>
In-Reply-To: <195644@nixpkgs.nixlore.dev>
References: <195644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195644#issuecomment-1278723732
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What exactly does [8b30afd](https://github.com/NixOS/nixpkgs/commit/8b30afdd78c761bfeb92a6509b4fad2ad1461f75) do? How does this preserve .override?
> 
> Can you give an example of what doesn't work before this but works after?

Before: `mariadb_106.override` -> `error: attribute 'override' missing`
After: `mariadb-embedded = mariadb_106.override { withEmbedded = true; }`
