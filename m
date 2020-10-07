From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable evaluation broken on Hydra
Date: Wed, 07 Oct 2020 09:11:22 +0000
Message-ID: <99236.c704803141@nixpkgs.nixlore.dev>
In-Reply-To: <99236@nixpkgs.nixlore.dev>
References: <99236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99236#issuecomment-704803141
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s certainly not impossible that hydra.nixos.org has different settings. But I would note that this vanilla `hydra-eval-jobs` command does succeed on current `nixos-unstable` and on the parent commits of the commits I noted. If my (lack of) settings are what caused it to fail, it would be quite a coincidence for it to have suddenly started to fail *now*.
