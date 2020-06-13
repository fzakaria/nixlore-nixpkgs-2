From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dust3D
Date: Sat, 13 Jun 2020 20:17:23 +0000
Message-ID: <90231.c643673003@nixpkgs.nixlore.dev>
In-Reply-To: <90231@nixpkgs.nixlore.dev>
References: <90231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90231#issuecomment-643673003
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CGAL shouldn't be an issue for people wanting to use the program, as the parts are either dual licensed GPL+commercial or LGPL+commercial, so the combination of dust3d and cgal can be used under GPL. CGAL is also already packaged in nixpkgs.

The weirdly licensed dependency is actually instant-meshes, which appears to be BSD 3-clause with an added paragraph.
