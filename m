From: "kili-ilo" <kili-ilo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops doesn't build
Date: Fri, 05 Nov 2021 04:16:51 +0000
Message-ID: <138584.c961615797@nixpkgs.nixlore.dev>
In-Reply-To: <138584@nixpkgs.nixlore.dev>
References: <138584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138584#issuecomment-961615797
X-GitHub-Login: kili-ilo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Thank you, they helped me solve my problem - somehow my `~/.cache/nix` was owned by `root:staff` instead of `jan:staff`.
