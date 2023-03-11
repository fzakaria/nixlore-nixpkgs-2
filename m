From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: update configuration
Date: Sat, 11 Mar 2023 19:48:50 +0000
Message-ID: <208605.c1464997961@nixpkgs.nixlore.dev>
In-Reply-To: <208605@nixpkgs.nixlore.dev>
References: <208605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208605#issuecomment-1464997961
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gitea appears to have an upstream unit definition: https://github.com/go-gitea/gitea/blob/main/contrib/systemd/gitea.service

I'd suggest to try to contribute these changes back. Generally upstream devs know their software better than we do and if we try to do that on our own, I'm a bit afraid that we'll end up with people wondering why e.g. gpg doesn't work (problem was that `memlock`-syscalls were prohibited).

Anyways, cc @techknowlogick for a review, they seem to be involved with the development as well.
