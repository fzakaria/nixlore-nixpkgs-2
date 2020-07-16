From: "fx-chun" <fx-chun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vala doesn't cross-compile
Date: Thu, 16 Jul 2020 16:59:47 +0000
Message-ID: <93248.c659542832@nixpkgs.nixlore.dev>
In-Reply-To: <93248@nixpkgs.nixlore.dev>
References: <93248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93248#issuecomment-659542832
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vala` builds for me cross platform on master (`dc1c3f3203b455f1abb62880ca925f1ccd1e9e2c`).

I was able to get `dconf` to build by placing `vala` in `buildInputs` (though that's probably not where it's supposed to go).
