From: "lwestlund" <lwestlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris fails with `No such file or directory` when installing something
Date: Sun, 12 Sep 2021 13:56:03 +0000
Message-ID: <137367.c917641233@nixpkgs.nixlore.dev>
In-Reply-To: <137367@nixpkgs.nixlore.dev>
References: <137367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137367#issuecomment-917641233
X-GitHub-Login: lwestlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes a lot of sense, and probably solves my issue even though I have not tested it yet. 

To answer your question, I am not sure why I ended up with `lutris-unwrapped`. I think that I tested both and noticed that I got a `lutris` executable from both, and after only skimming through the nix-files I went with `lutris-unwrapped` because it was mentioned in the latest commit to `lutris/default.nix`. Guess I should have read a bit more in detail in `lutris/fhsenv.nix` where I now see the wrapping being done. 

Anyway, I guess that this also serves its purpose to tell other newcomers which one to use!
