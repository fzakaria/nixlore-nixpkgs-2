From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabai: 3.3.4 -> 3.3.6
Date: Sat, 09 Jan 2021 16:54:57 +0000
Message-ID: <108861.c757334638@nixpkgs.nixlore.dev>
In-Reply-To: <108861@nixpkgs.nixlore.dev>
References: <108861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108861#issuecomment-757334638
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rubas No worries. Make sure you're testing builds (as indicated in your checked items in the PR description) before submitting a PR :)

This doesn't concern @koekeishiya. This is a package maintained outside of his purview.  
Using an Xcode toolchain (as in Homebrew, for instance), yabai builds fine on Big Sur.  

This is a nuance imposed by nixpkgs. I plan on updating the package to use `darwin-stubs` at some point, I just don't have the time at the moment
