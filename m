From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: support machine protocol
Date: Thu, 24 Nov 2022 22:07:52 +0000
Message-ID: <191713.c1326862935@nixpkgs.nixlore.dev>
In-Reply-To: <191713@nixpkgs.nixlore.dev>
References: <191713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191713#issuecomment-1326862935
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does this lack a release notes entry? In fact that's breaking configs at runtime when using e.g. `hostName = "ssh-ng://builder";`. Yes, you can use `protocol` now, but given that it's not even documented and the module doesn't warn you, you'll only find out about it after rolling out this change.
