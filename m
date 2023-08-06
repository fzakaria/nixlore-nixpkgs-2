From: "trevnels" <trevnels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode/vscodium: Random crashes
Date: Sun, 06 Aug 2023 21:37:53 +0000
Message-ID: <237978.c1666973461@nixpkgs.nixlore.dev>
In-Reply-To: <237978@nixpkgs.nixlore.dev>
References: <237978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237978#issuecomment-1666973461
X-GitHub-Login: trevnels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hit this today. I've noticed that `codium --verbose` doesn't crash while `codium` does. Passing `--disable-gpu` also solves the issue, though I'm not sure why `--verbose` seems to as well.
