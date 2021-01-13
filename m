From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdlpop: init at 1.21
Date: Wed, 13 Jan 2021 03:15:46 +0000
Message-ID: <109146.c759176646@nixpkgs.nixlore.dev>
In-Reply-To: <109146@nixpkgs.nixlore.dev>
References: <109146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109146#issuecomment-759176646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In view of the build report, I'm restricting the package to Linux-only in the new force-push. I don't know how to make SDL builds work on Darwin.

Please change platform back to Unix and mark it as broken on Darwin. Upstream has releases for it and it shouldn't be too hard to get this working later down the line. Setting platform to Linux implies that upstream has nothing about Darwin support.
