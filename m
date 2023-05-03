From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antora: repackage using buildNpmPackage
Date: Wed, 03 May 2023 09:19:11 +0000
Message-ID: <229512.r1410494028@nixpkgs.nixlore.dev>
In-Reply-To: <229512@nixpkgs.nixlore.dev>
References: <229512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229512#pullrequestreview-1410494028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is fine to not regen the nodePackages lock file all the time to reduce merge conflicts. On the next regen the entries will just disappear and until then we have some dead code but the workflow is going to be so much nicer.
