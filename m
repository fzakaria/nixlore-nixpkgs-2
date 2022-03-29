From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty0.24.4 : "ld: -stack_size option can only be used when linking a main executable" in aarch64-darwin
Date: Tue, 29 Mar 2022 17:51:20 +0000
Message-ID: <165387.c1082196509@nixpkgs.nixlore.dev>
In-Reply-To: <165387@nixpkgs.nixlore.dev>
References: <165387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165387#issuecomment-1082196509
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a brutal `git bisect`, my guess is that this started to break due to a change that landed on a staging branch first.
