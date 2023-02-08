From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.mkDerivation: use lib.{fix,extends} instead of //
Date: Wed, 08 Feb 2023 15:02:03 +0000
Message-ID: <171543.c1422734015@nixpkgs.nixlore.dev>
In-Reply-To: <171543@nixpkgs.nixlore.dev>
References: <171543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171543#issuecomment-1422734015
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should use lib.fix and lib.extends instead of .overrideAttrs as those have less performance impact

Like i did here https://github.com/NixOS/nixpkgs/pull/211685/files#diff-b722c446a7a9291cb6e94d163d58351951ab9293999a54429883b5982fc8b1d6R19
