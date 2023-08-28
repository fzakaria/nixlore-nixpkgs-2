From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: don't use `fortify-headers` for non-gcc compilers
Date: Mon, 28 Aug 2023 14:01:28 +0000
Message-ID: <251942.c1695756204@nixpkgs.nixlore.dev>
In-Reply-To: <251942@nixpkgs.nixlore.dev>
References: <251942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251942#issuecomment-1695756204
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to re-target this to master as it should only cause rebuilds for clang/musl users, where things are already a bit broken.
