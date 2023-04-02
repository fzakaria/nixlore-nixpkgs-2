From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gut: init at 0.2.7
Date: Sun, 02 Apr 2023 06:52:55 +0000
Message-ID: <224267.c1493247936@nixpkgs.nixlore.dev>
In-Reply-To: <224267@nixpkgs.nixlore.dev>
References: <224267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224267#issuecomment-1493247936
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't this depend on git?

Well, for one, Git is required to use Nix flakes (I just learned that the hard way: by removing Git from my NixOS configuration).

Also, I don't see any other Git related package propagating the Git dependency (e.g., [`lazygit`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/lazygit/default.nix)).
