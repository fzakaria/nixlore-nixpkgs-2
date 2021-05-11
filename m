From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost-build: fix darwin build
Date: Tue, 11 May 2021 13:20:04 +0000
Message-ID: <122581.c838460751@nixpkgs.nixlore.dev>
In-Reply-To: <122581@nixpkgs.nixlore.dev>
References: <122581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122581#issuecomment-838460751
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, actually, I'd like to patch the default toolset to use clang instead. That'll fix dependants that rely on the default. Will force push.
