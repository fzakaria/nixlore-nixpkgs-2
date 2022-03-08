From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-music-kontrollers: init
Date: Tue, 08 Mar 2022 22:48:56 +0000
Message-ID: <106822.r903671922@nixpkgs.nixlore.dev>
In-Reply-To: <106822@nixpkgs.nixlore.dev>
References: <106822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106822#pullrequestreview-903671922
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the derivations looks fine, but at least lv2lint and patchmatrix are outdated. would also agree with @papojari that at least the lv2 plugins should not live at the nixpkgs toplevel, their names are a little too generic sometimes.

if you want to take over patchmatrix maintenance that's also fine, as long as we avoid having two of them :)
