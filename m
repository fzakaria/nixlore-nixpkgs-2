From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discourse: Fix plugin support
Date: Wed, 23 Jun 2021 19:06:29 +0000
Message-ID: <127931.c867087882@nixpkgs.nixlore.dev>
In-Reply-To: <127931@nixpkgs.nixlore.dev>
References: <127931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127931#issuecomment-867087882
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've simplified the fix, but it should be equivalent to earlier - it evaluates to the same derivations as before the change, both with and without plugins.
