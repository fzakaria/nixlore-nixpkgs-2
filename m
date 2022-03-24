From: "loicreynier" <loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add python pandoc-xnos
Date: Thu, 24 Mar 2022 12:27:39 +0000
Message-ID: <164328.c1077574750@nixpkgs.nixlore.dev>
In-Reply-To: <164328@nixpkgs.nixlore.dev>
References: <164328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164328#issuecomment-1077574750
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @fabaff Oops, it was spotted in #164552 that these filters should probably be packaged as `pythonApplication` (not `pythonPackage`), since they are not intended to use via `import`. I'll make the necessary changes (hopefully this week, quite busy now) and change the respective commits and PR to that effect.

I agree that individual filters should be packaged as `pythonApplication` but `pandoc-xnos` is also a library and may be used as a package in some projects. In that regards, should not it be build as  a `pythonPackage`?
