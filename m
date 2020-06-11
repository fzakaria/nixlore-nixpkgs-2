From: "kaliumxyz" <kaliumxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] micropro: init at 0.4
Date: Thu, 11 Jun 2020 20:13:38 +0000
Message-ID: <89689.c642904124@nixpkgs.nixlore.dev>
In-Reply-To: <89689@nixpkgs.nixlore.dev>
References: <89689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89689#issuecomment-642904124
X-GitHub-Login: kaliumxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IvarWithoutBones I've split up the package in stable and unstable, moved to using leaveDotGit so that the package can be build as intended (which sadly does mean that we need to keep using fetchgit), fixed the manpages and the udev files, it should be good to go now c: Thank you for your help and feedback so far!
