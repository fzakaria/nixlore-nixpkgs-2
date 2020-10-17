From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel hasn't updated for 3+ weeks
Date: Sat, 17 Oct 2020 20:34:58 +0000
Message-ID: <100849.c711076843@nixpkgs.nixlore.dev>
In-Reply-To: <100849@nixpkgs.nixlore.dev>
References: <100849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100849#issuecomment-711076843
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://github.com/NixOS/nixpkgs/issues/99257#issuecomment-703607739:
> Step 1 is done. So nixpkgs-channels doesn't contain branches for nixos-20.09.
> I'll set the milestone for this issue to 21.03 as a reminder to archive the repo around then.

I guess we should additionally do one of the following regarding the `nixpkgs-channels` repository then:
- Delete the `nixos-unstable` branch
- Keep updating the `nixos-unstable` branch until the repo is archived (21.03)
  - And delete the `nixos-unstable` branch before archiving so that scripts hopefully fail noticeably (vs. silently do nothing)?

(cc @edolstra)
