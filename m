From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygments: set mainProgram
Date: Fri, 24 Mar 2023 13:30:54 +0000
Message-ID: <222340.c1482802542@nixpkgs.nixlore.dev>
In-Reply-To: <222340@nixpkgs.nixlore.dev>
References: <222340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222340#issuecomment-1482802542
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the program is only a cli, it should be moved to top-level. If the scripts inside of it are commonly used, it can get a top-level entry, not everything that has a bin directory needs one.
