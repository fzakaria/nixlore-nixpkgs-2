From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: We should make all .desktop files executable
Date: Tue, 29 Dec 2020 20:11:21 +0000
Message-ID: <107826.c752226087@nixpkgs.nixlore.dev>
In-Reply-To: <107826@nixpkgs.nixlore.dev>
References: <107826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107826#issuecomment-752226087
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the absolute path in `*.desktop` files, [see also](https://github.com/NixOS/nixpkgs/pull/107761#commitcomment-45478811):
> FYI, the latest recommendation is to not use absolute paths in the Exec= directive. Rationale: .desktop files are often copied to $HOME/... for auto-starting, which means they bit-rot...
