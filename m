From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monotone-1.1-unstable-2021-05-01 genkey fatal error
Date: Tue, 17 Aug 2021 21:19:42 +0000
Message-ID: <134469.c900638121@nixpkgs.nixlore.dev>
In-Reply-To: <134469@nixpkgs.nixlore.dev>
References: <134469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134469#issuecomment-900638121
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I can't understand if the package is updated already.
>I looked at your changelog and don't see the version change. Is it like it should be? How can I know that package is updated?

https://status.nixos.org/ should show as latest commit included in the channel a commit fresher than the merge. It's not yet there.

(the version should not change, though)

Alternatively, you could say that https://hydra.nixos.org/build/150117840  has to happen…

(then you can nix-store -r its output path — it will be substituted from the binary cache, and just run mtn invoked with the full path…)
