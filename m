From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord requires upgrade to 0.0.12
Date: Thu, 25 Mar 2021 20:03:08 +0000
Message-ID: <97828.c807387707@nixpkgs.nixlore.dev>
In-Reply-To: <97828@nixpkgs.nixlore.dev>
References: <97828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97828#issuecomment-807387707
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since NixOS is built to be reproducible, I don't think it would be possible to introduce something like that. I don't think a package is rebuilt unless the derivation has changed, and since a hypothetical `discord-latest` derivation would never change, neither would the package. 

However there are bots for this, like r-ryantm. I don't know how it works, or why it doesn't seem to update discord automatically, but I think that bot is the way to go, I'll create a PR for this for now.
