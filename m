From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/make-options-doc: Explain docbook to markdown migration
Date: Sat, 17 Sep 2022 13:40:07 +0000
Message-ID: <191647.r1111438029@nixpkgs.nixlore.dev>
In-Reply-To: <191647@nixpkgs.nixlore.dev>
References: <191647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191647#pullrequestreview-1111438029
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe we should split the single check for both docbook and consistency into a docbook check plus explanation first and a consistency check later to avoid printing the docbook explanation after a consistency error. otherwise looks very good.
