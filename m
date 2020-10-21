From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 3.10.9 -> 3.14.16
Date: Wed, 21 Oct 2020 07:56:24 +0000
Message-ID: <101201.r513401604@nixpkgs.nixlore.dev>
In-Reply-To: <101201@nixpkgs.nixlore.dev>
References: <101201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101201#pullrequestreview-513401604
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi. Thanks for the PR.

For QGIS, we try to stay to the LTR version since it is easier to maintain across releases.

The current LTR is 3.10.10. We could probably have a `qgis-head` that can try to track the most recent version, but this is way less convinient to handle.

I would really prefer to stay in the LTR branch if this is OK with you.
