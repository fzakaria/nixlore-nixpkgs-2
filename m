From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustdesk doesn't build
Date: Sat, 10 Dec 2022 01:49:11 +0000
Message-ID: <205366.c1344972619@nixpkgs.nixlore.dev>
In-Reply-To: <205366@nixpkgs.nixlore.dev>
References: <205366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205366#issuecomment-1344972619
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to the upgrade to Rust 1.65 in https://github.com/NixOS/nixpkgs/pull/199664. I'm sorry for the inconvenience and will take care of fixing this. The caveat is that I need to fix my system first, which I broke somehow trying to install the new version of nix 😅
