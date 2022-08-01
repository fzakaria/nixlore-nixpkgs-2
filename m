From: "epetousis" <epetousis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildDotnetModule: use platform-agnostic cp format
Date: Mon, 01 Aug 2022 11:23:13 +0000
Message-ID: <184499.c1201070474@nixpkgs.nixlore.dev>
In-Reply-To: <184499@nixpkgs.nixlore.dev>
References: <184499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184499#issuecomment-1201070474
X-GitHub-Login: epetousis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Much better idea (and pretty obvious, in hindsight), thanks for the suggestion. I've pushed a commit that switches all relevant commands used to their coreutils versions.
