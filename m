From: "JeffreyBenjaminBrown" <JeffreyBenjaminBrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc3-plugins: init at 3.11.1
Date: Sun, 21 Nov 2021 21:02:45 +0000
Message-ID: <142626.c974895312@nixpkgs.nixlore.dev>
In-Reply-To: <142626@nixpkgs.nixlore.dev>
References: <142626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142626#issuecomment-974895312
X-GitHub-Login: JeffreyBenjaminBrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds good to me, Lily! The plugins don't load for me by default, so I've been pfaffing around with symlinks and the `ugenPluginsPath` server option (`-U` at the command line) instead of having SuperCollider load from the system folder like it does by default. 

I'm not sure how to reconcile what looks like a pull request you've made to `nixpkgs` with the one I made. You're suggesting a way to modify the one I made, right? Yours looks cooler -- it's got tests! -- and I'm not looking for authorship. If your pull request is in fact better I'm happy to cede mine for yours.
