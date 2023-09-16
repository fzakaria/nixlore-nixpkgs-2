From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: [packaging improvement]: lift `version`, `src`,`rev` one level higher to make it more convenient to override
Date: Sat, 16 Sep 2023 10:54:48 +0000
Message-ID: <255456.c1722203509@nixpkgs.nixlore.dev>
In-Reply-To: <255456@nixpkgs.nixlore.dev>
References: <255456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255456#issuecomment-1722203509
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, it was just my mistake: a `rec` in `prev.vscode.overrideAttrs (_:  rec { ...` makes this actually work.

Sorry for the noise...
