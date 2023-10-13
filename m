From: "winny-" <winny-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pre-commit pygrep hooks fail: Error while finding module specification for 'pre_commit.languages.pygrep'
Date: Fri, 13 Oct 2023 23:22:51 +0000
Message-ID: <173707.c1762371739@nixpkgs.nixlore.dev>
In-Reply-To: <173707@nixpkgs.nixlore.dev>
References: <173707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173707#issuecomment-1762371739
X-GitHub-Login: winny-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you pull in the above mentioned `(python3.withPackages (_: [ pre-commit ]))` into your environment, it should work.  For best results, I recommend putting it into your flake/shell.nix (& use direnv) or systemPackages.
