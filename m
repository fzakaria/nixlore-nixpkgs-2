From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferretdb: 0.9.2 -> 0.9.3
Date: Fri, 17 Mar 2023 10:28:45 +0000
Message-ID: <220997.c1473624229@nixpkgs.nixlore.dev>
In-Reply-To: <220997@nixpkgs.nixlore.dev>
References: <220997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220997#issuecomment-1473624229
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have disabled the unit tests and instead implemented a installCheckPhase that does `ferretdb --version | grep ${version}` as suggested.
