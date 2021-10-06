From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make setgid wrappers root-owned
Date: Wed, 06 Oct 2021 07:45:16 +0000
Message-ID: <140359.c935674341@nixpkgs.nixlore.dev>
In-Reply-To: <140359@nixpkgs.nixlore.dev>
References: <140359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140359#issuecomment-935674341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 This sounds like a bad idea since people might want to explicitly run setgid wrappers as this user. To make them happy we'd have to have a way to disable this assertion, causing more confusion.

> It should be safe to use root for wrappers that are setgid but not setuid.

I meant setuid. If it is unsafe we should not support it.
