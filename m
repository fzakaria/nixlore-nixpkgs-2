From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages: doc
Date: Sun, 10 Jan 2021 12:47:47 +0000
Message-ID: <108937.c757470788@nixpkgs.nixlore.dev>
In-Reply-To: <108937@nixpkgs.nixlore.dev>
References: <108937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108937#issuecomment-757470788
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can test to see if this worked by running this in your checkout of Nixpkgs.
```ShellSession
$ cd doc
$ nix-build && nix-shell -p python3 --run 'python3 -m http.server --directory ./result/share/doc/nixpkgs'
```
For me it still renders incorrectly.

https://user-images.githubusercontent.com/8219659/104123261-ff87c680-5341-11eb-8e50-b1014de00718.png
