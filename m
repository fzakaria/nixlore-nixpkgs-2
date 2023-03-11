From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 110.0.5481.177 -> 111.0.5563.65
Date: Sat, 11 Mar 2023 18:26:36 +0000
Message-ID: <220388.c1464974628@nixpkgs.nixlore.dev>
In-Reply-To: <220388@nixpkgs.nixlore.dev>
References: <220388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220388#issuecomment-1464974628
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I manually backported the update in #220710 - forgot to consider the LLVM changes... (luckily M111 should still build fine with LLVM 14).
