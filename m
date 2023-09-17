From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: protect wildcards in flags
Date: Sun, 17 Sep 2023 01:55:53 +0000
Message-ID: <255208.rc1328030942@nixpkgs.nixlore.dev>
In-Reply-To: <255208.patch.df8b425f8990@nixpkgs.nixlore.dev>
References: <255208@nixpkgs.nixlore.dev> <255208.patch.df8b425f8990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255208#discussion_r1328030942
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh

Any chance that there's something relying on the current behaviour?
