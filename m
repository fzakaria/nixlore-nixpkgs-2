From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: allow overriding networkingOptions
Date: Fri, 23 Dec 2022 10:57:38 +0000
Message-ID: <167064.c1363849391@nixpkgs.nixlore.dev>
In-Reply-To: <167064@nixpkgs.nixlore.dev>
References: <167064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167064#issuecomment-1363849391
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj would you be more open to a documentation PR, that:

- mentions that the `user` backend is hard-coded
- explains how to override it with `lib.mkForce`
