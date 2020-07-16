From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser fails to start with webkit backend
Date: Thu, 16 Jul 2020 16:57:00 +0000
Message-ID: <93273.c659541249@nixpkgs.nixlore.dev>
In-Reply-To: <93273@nixpkgs.nixlore.dev>
References: <93273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93273#issuecomment-659541249
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can just revert the commit I mentioned: that should take care of also enabling qtwebkit by default, which is probably what you want. To make a PR you should target the master branch, also take a look at the [contributing guide](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
