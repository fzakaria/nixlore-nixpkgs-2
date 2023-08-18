From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Cargo packages
Date: Fri, 18 Aug 2023 05:05:23 +0000
Message-ID: <249306.c1683358353@nixpkgs.nixlore.dev>
In-Reply-To: <249306@nixpkgs.nixlore.dev>
References: <249306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249306#issuecomment-1683358353
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that reverting the commit on master indeed solves the issue for me. However since it is a security patch I shouldn't just revert it. Any help would be appreciated as I have no idea how cargoDeps and openssl are connected.
