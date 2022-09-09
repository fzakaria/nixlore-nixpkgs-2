From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.cmdliner: default to 1.1
Date: Fri, 09 Sep 2022 19:08:46 +0000
Message-ID: <190469.c1242363624@nixpkgs.nixlore.dev>
In-Reply-To: <190469@nixpkgs.nixlore.dev>
References: <190469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190469#issuecomment-1242363624
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As long as we temporarily disable the tests of `mdx` and `irmin-pack`, I think this is fine. Other than on `irmin-pack`, nothing really depends on the irmin packages, so breaking them is not too bad.
