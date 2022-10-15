From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-actions executable updated itself
Date: Sat, 15 Oct 2022 21:46:35 +0000
Message-ID: <187009.c1279837737@nixpkgs.nixlore.dev>
In-Reply-To: <187009@nixpkgs.nixlore.dev>
References: <187009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187009#issuecomment-1279837737
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this what we want? [actions/runner#2201](https://github.com/actions/runner/pull/2201)

Sadly, no -- we call config.sh directly.

I'm going to go ahead and open an issue upstream for this myself (in a few hours from now).
