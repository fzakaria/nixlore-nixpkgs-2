From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ramboxpro: Migrate to using an AppImage
Date: Mon, 11 Jan 2021 13:48:17 +0000
Message-ID: <108787.r565365822@nixpkgs.nixlore.dev>
In-Reply-To: <108787@nixpkgs.nixlore.dev>
References: <108787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108787#pullrequestreview-565365822
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do think Rambox CE is a Electron app too, it is just that they repackaged the .deb instead (that I think includes a copy of Electron).

BTW, the reason I am asking this is because it seems both packages could have the exact same derivation, just with different src inputs. This would make maintaining both versions easier.
