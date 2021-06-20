From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noisetorch: 0.10.1 -> 0.11.3
Date: Sun, 20 Jun 2021 20:31:17 +0000
Message-ID: <127457.c864607980@nixpkgs.nixlore.dev>
In-Reply-To: <127457@nixpkgs.nixlore.dev>
References: <127457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127457#issuecomment-864607980
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 i think the package is broken on non-nixos, since the capabilities aren't set - as i pointed out in the PR description.

Is there are way to set the capabilities at buildtime? Or just set the package for nixos only?

(I probably should have made the PR a draft, but i thought whoever merged the PR would read the comment and then give feedback)
