From: "dinkopehar" <dinkopehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Specifying multiple pythons results in collision
Date: Mon, 03 Oct 2022 07:44:32 +0000
Message-ID: <194090.c1265058454@nixpkgs.nixlore.dev>
In-Reply-To: <194090@nixpkgs.nixlore.dev>
References: <194090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194090#issuecomment-1265058454
X-GitHub-Login: dinkopehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LunNova 

I understand that solution, I will work with that in future.
What I hoped for, as in `Brew` package manager:

- `python@3.8` -> `Python38` _(nix variant)_
- `python@3.9` -> `Python39` _(nix variant)_
- `python@3.10` -> `Python310` _(nix variant)_

is that Brew supports installed all of these Python's together, but only Python 3.10 is marked as Python3. Which results in `python3` pointing to `python3.10`, but `python3.9` is available. I don't see a reason to try to link every python to `python3` ?
