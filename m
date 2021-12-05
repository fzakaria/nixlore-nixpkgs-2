From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pre-commit: fix hook-tmpl
Date: Sun, 05 Dec 2021 08:05:29 +0000
Message-ID: <148353.r823360291@nixpkgs.nixlore.dev>
In-Reply-To: <148353@nixpkgs.nixlore.dev>
References: <148353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148353#pullrequestreview-823360291
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

pre-commit shouldn't be in wlc's propagatedBuildInputs anyway, it's not in https://github.com/WeblateOrg/wlc/blob/main/requirements.txt
