From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set pipefail in nixos-install.sh
Date: Thu, 12 Oct 2023 18:51:18 +0000
Message-ID: <257186.r1674927201@nixpkgs.nixlore.dev>
In-Reply-To: <257186@nixpkgs.nixlore.dev>
References: <257186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257186#pullrequestreview-1674927201
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

AFACS, there is only one pipe in that file, which means this shouldn't cause regressions. (In case there was code that relied on not propagating pipe failure.)

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
