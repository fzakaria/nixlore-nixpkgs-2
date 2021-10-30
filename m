From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yices: drop symlink hack, avoid ldconfig on linux
Date: Sat, 30 Oct 2021 20:45:48 +0000
Message-ID: <143830.r793613812@nixpkgs.nixlore.dev>
In-Reply-To: <143830@nixpkgs.nixlore.dev>
References: <143830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143830#pullrequestreview-793613812
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, can't test on darwin right now, but should effectively restore the old behavior (as the `ln` would just silently fail).

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>
