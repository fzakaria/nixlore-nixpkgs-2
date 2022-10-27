From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperfine: add runtime dependency on bash.out
Date: Thu, 27 Oct 2022 05:58:27 +0000
Message-ID: <197531.c1293032372@nixpkgs.nixlore.dev>
In-Reply-To: <197531@nixpkgs.nixlore.dev>
References: <197531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197531#issuecomment-1293032372
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Has [matthewbauer/nix-bundle#15](https://github.com/matthewbauer/nix-bundle/issues/15) been fixed?
> 
> Not as far as I know but that issue is about the bundle itself requiring the host to have certain executables in place while here this is a case of hyperfine needing `sh` to run but not declaring the dependency, right?

Right. I was just wondering since you said in the PR message:

> Usually sh should be in the PATH from the OS already, however when using nix bundle you can run into situations where this is no longer given as there is no explicit dependency specified.
