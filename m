From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "unscd: init at 0.53"
Date: Mon, 18 Apr 2022 11:38:45 +0000
Message-ID: <169190.c1101334824@nixpkgs.nixlore.dev>
In-Reply-To: <169190@nixpkgs.nixlore.dev>
References: <169190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169190#issuecomment-1101334824
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think defaultText is a required field for an option, but I may be wrong here.

it is if the `default` references `pkgs` or `config` in some way, which is what happened here
