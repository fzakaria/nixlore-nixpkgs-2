From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-to-sqlite: add beautifulsoup4
Date: Thu, 21 Sep 2023 18:51:34 +0000
Message-ID: <256545.r1638506896@nixpkgs.nixlore.dev>
In-Reply-To: <256545@nixpkgs.nixlore.dev>
References: <256545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256545#pullrequestreview-1638506896
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc it looks like this is an optional dep for githhub-to-sqlite: https://github.com/dogsheep/github-to-sqlite/blob/56a918f6a6285855fb1bd086b60b44144279a95a/setup.py#L30

Would you mind making it optional and default to `false` for `propagatedBuildInputs`?
