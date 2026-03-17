From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add support for RFC108 imperative containers
Date: Tue, 17 Mar 2026 18:43:19 +0000
Message-ID: <216025.c4077223126@nixpkgs.nixlore.dev>
In-Reply-To: <216025@nixpkgs.nixlore.dev>
References: <216025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216025#issuecomment-4077223126
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking now at the GitHub checks, it seems that the build is failing due to #353225 . I implemented my suggested fix from there into one of the changes in this PR. I'll need to get some NixOS networking people to review.

CC @rnhmjoj as it may relate to https://github.com/NixOS/nixpkgs/issues/445496#issuecomment-4053227885
