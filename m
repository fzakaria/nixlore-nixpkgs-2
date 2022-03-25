From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchpatch: add `relative`
Date: Fri, 25 Mar 2022 09:44:44 +0000
Message-ID: <165327.c1078836048@nixpkgs.nixlore.dev>
In-Reply-To: <165327@nixpkgs.nixlore.dev>
References: <165327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165327#issuecomment-1078836048
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, yes, I looked at each patch carefully. The only one whose `includes` wasn't redundant is the first CGAL patch, but I saw that the patch was only replacing `NULL` with `nullptr` (https://github.com/CGAL/cgal/pull/3979) and the build still succeeded so I left the whole directory in. (Sorry, should have mentioned that)
