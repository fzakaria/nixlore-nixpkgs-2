From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.9 - pandas on MacOS fails to install
Date: Tue, 13 Apr 2021 10:58:06 +0000
Message-ID: <119264.c818645712@nixpkgs.nixlore.dev>
In-Reply-To: <119264@nixpkgs.nixlore.dev>
References: <119264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119264#issuecomment-818645712
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't using the latest version of unstable. Solved by updating:
```
nix-channel --update
```
