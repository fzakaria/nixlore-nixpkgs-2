From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/tools: switch to fetchFromGitHub part 2
Date: Sun, 19 Sep 2021 23:22:50 +0000
Message-ID: <138573.c922554519@nixpkgs.nixlore.dev>
In-Reply-To: <138573@nixpkgs.nixlore.dev>
References: <138573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138573#issuecomment-922554519
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

most people use `sha256` as the attribute name and both sri and the normal form are used in nixpkgs
I don't think we will default to or widely adopt sha512 any time soon, so there isn't much of a downside to just change all the `hash`s to `sha256`s which everything is used to
you don't need to change the hash, `sha256` also accepts the sri form
