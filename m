From: "miampf" <miampf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: armorpaint
Date: Thu, 10 Oct 2024 15:36:12 +0000
Message-ID: <154789.c2405456463@nixpkgs.nixlore.dev>
In-Reply-To: <154789@nixpkgs.nixlore.dev>
References: <154789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154789#issuecomment-2405456463
X-GitHub-Login: miampf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a working derivation [here](https://codeberg.org/motte/armorpaint-nix) for everybody who's interested. I do plan on adding it to nix packages eventually, however, I currently have to package HEAD instead of a tag since they moved a lot of their structure around, deleted some repos, etc. which makes it very hard to package 23.09. Once a new release comes out I'll open a PR (or if I get sick of waiting :) ). Also, I currently only have it packaged for linux (the main reason for that is that I don't own a mac so I can't really test derivations for it).
