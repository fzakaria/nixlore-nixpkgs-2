From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn2nix doesn't use .npmrc settings
Date: Tue, 05 Oct 2021 06:36:45 +0000
Message-ID: <139227.c934110565@nixpkgs.nixlore.dev>
In-Reply-To: <139227@nixpkgs.nixlore.dev>
References: <139227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139227#issuecomment-934110565
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nice find!
The problem with this it seems is that your secret will end up in the nix store.
In this case, you don't like using a path and having the file directly available on disc ?
You could potentially use nix to make sure that file ends up in etc for example and instead of fetchurl, just use the reference to that path.
