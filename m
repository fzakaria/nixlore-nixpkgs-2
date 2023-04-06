From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn2nix "Couldn't find any versions that matches in our cache"
Date: Thu, 06 Apr 2023 10:41:28 +0000
Message-ID: <190681.c1498861692@nixpkgs.nixlore.dev>
In-Reply-To: <190681@nixpkgs.nixlore.dev>
References: <190681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190681#issuecomment-1498861692
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I remember correctly, the issue is that mkYarnPackage does not import the workspace resolutions.
See https://classic.yarnpkg.com/lang/en/docs/selective-version-resolutions/
In this case https://github.com/marp-team/marp-cli/blob/d31219521c9adba7366121f1deaf05394f14c2af/package.json#L162-L165

See https://github.com/NixOS/nixpkgs/pull/214952#issuecomment-1498713830
