From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/firejail: wrappedPackages
Date: Wed, 07 Jul 2021 15:30:15 +0000
Message-ID: <108204.c875703467@nixpkgs.nixlore.dev>
In-Reply-To: <108204@nixpkgs.nixlore.dev>
References: <108204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108204#issuecomment-875703467
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<s>I pushed an additional commit using makeWrapper to simplify the implementation. I would think this would reduce the likelihood of a circular wrapping issue.</s> edit: I reverted this commit because it was based on an error of makeWrapper usage. I no longer think it's possible to use makeWrapper for this application.
