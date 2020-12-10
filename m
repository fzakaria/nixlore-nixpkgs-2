From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to authenticate with gpg on ssh session with initrd gpgcard option activated
Date: Thu, 10 Dec 2020 20:29:00 +0000
Message-ID: <106563.c742778991@nixpkgs.nixlore.dev>
In-Reply-To: <106563@nixpkgs.nixlore.dev>
References: <106563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106563#issuecomment-742778991
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Actually on unstable, it seems impossible to forward GPG agent to a remote ssh from a yubikey.` I used this, gpg forwarding, about an hour ago. There might be something complicated about using GPG with luksroot, but there's nothing broken about just forwarding a gpg socket on unstable.
