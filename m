From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord fails to build on unstable
Date: Mon, 15 Jun 2020 13:47:14 +0000
Message-ID: <90475.c644145564@nixpkgs.nixlore.dev>
In-Reply-To: <90475@nixpkgs.nixlore.dev>
References: <90475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90475#issuecomment-644145564
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your report! It appears that @rtldg already fixed that [yesterday](https://github.com/NixOS/nixpkgs/commit/4f7d82999145ca1d4514c3c72d510a2dbe1b5d52#diff-cbea7d49db86f0deb9f01862c30b5d6f). :-)

If you do not want to wait till the unstable channel is updated, you can use:

    nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz -p discord
