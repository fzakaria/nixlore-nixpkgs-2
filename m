From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] Nautilus unable to open GVFS paths
Date: Mon, 13 Jul 2020 11:38:11 +0000
Message-ID: <89542.c657508805@nixpkgs.nixlore.dev>
In-Reply-To: <89542@nixpkgs.nixlore.dev>
References: <89542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89542#issuecomment-657508805
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I opened a PR for you. https://github.com/NixOS/nixpkgs/pull/93056

Can you help with testing?

Clone this repository in a folder of your choice. Then Run the automatic reviews:
```
git@github.com:NixOS/nixpkgs.git
git checkout 20.03
nix-shell -p nixpkgs-review --run "nixpkgs-review pr 93056"
```
And see if it builds. Thanks
