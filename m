From: "DanielSiepmann" <DanielSiepmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: php82Packages.composer 2.6.4
Date: Mon, 02 Oct 2023 06:44:25 +0000
Message-ID: <258524.c1742477220@nixpkgs.nixlore.dev>
In-Reply-To: <258524@nixpkgs.nixlore.dev>
References: <258524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258524#issuecomment-1742477220
X-GitHub-Login: DanielSiepmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't aware of that. But still the same git revision, even https://status.nixos.org/ showing a newer one.
Maybe some cache in between. The status also showed the old one for me some minutes ago, but now says it was changed 36 minutes ago. But no hurry, I can wait. Still curious what's holding back my system to fetch the latest state.

```console
date; rm -rf ~/.cache/nix; nix-channel --update; cat ~/.nix-defexpr/channels/nixpkgs/.git-revision
Mo 2. Okt 08:43:49 CEST 2023
unpacking channels...
0396d3b0fb7f62ddc79a506ad3e6124f01d2ed0a
```
