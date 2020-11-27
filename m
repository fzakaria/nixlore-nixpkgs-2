From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: Propagate packageOverrides to pythonForBuild
Date: Fri, 27 Nov 2020 15:15:29 +0000
Message-ID: <105113.c734880857@nixpkgs.nixlore.dev>
In-Reply-To: <105113@nixpkgs.nixlore.dev>
References: <105113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105113#issuecomment-734880857
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As follow-up of https://github.com/NixOS/nixpkgs/pull/104201 I think it would be good if we get rid of passing around `pythonForBuild` explicitly but instead have `pythonPackagesBuildHost`, for uniformity. As far as I can see that would solve this issue.
