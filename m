From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add python pandoc-xnos
Date: Tue, 22 Mar 2022 13:35:29 +0000
Message-ID: <164328.c1075188083@nixpkgs.nixlore.dev>
In-Reply-To: <164328@nixpkgs.nixlore.dev>
References: <164328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164328#issuecomment-1075188083
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff Oops, it was spotted in https://github.com/NixOS/nixpkgs/pull/164552 that these filters should probably be packaged as `pythonApplication` (not `pythonPackage`), since they are not intended to use via `import`. I'll make the necessary changes (hopefully this week, quite busy now) and change the respective commits and PR to that effect.
