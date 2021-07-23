From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojupyter: init at 0.3.2
Date: Fri, 23 Jul 2021 01:12:22 +0000
Message-ID: <103560.c885336735@nixpkgs.nixlore.dev>
In-Reply-To: <103560@nixpkgs.nixlore.dev>
References: <103560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103560#issuecomment-885336735
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if i'm reading this correctly, it looks like you need to pass a connection file argument, and that you do that from the kernel descriptor json via placeholder: https://github.com/clojupyter/clojupyter/blob/b54b30b5efa115937b7a85e708a7402bd9efa0ab/src/clojupyter/util.clj#L138

does the nixos jupyter package support generating kernel.json?
