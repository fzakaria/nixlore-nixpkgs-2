From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchPypi: move to top level
Date: Tue, 17 Jan 2023 17:19:49 +0000
Message-ID: <211256.c1385764931@nixpkgs.nixlore.dev>
In-Reply-To: <211256@nixpkgs.nixlore.dev>
References: <211256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211256#issuecomment-1385764931
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What problem does this solve?

I was struggling to find a good user interface when trying to implement `fetchPypi` support for [nurl](https://github.com/nix-community/nurl), this makes it easier that all the fetchers are top level

> And why an inherit instead of just moving the import altogether?

I didn't want to break anything by accident, I can do that instead if you think that's better
