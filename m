From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: add xdg_utils to PATH
Date: Wed, 21 Oct 2020 19:09:27 +0000
Message-ID: <100560.r514096814@nixpkgs.nixlore.dev>
In-Reply-To: <100560@nixpkgs.nixlore.dev>
References: <100560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100560#pullrequestreview-514096814
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It can't hurt anything, and it does appear Qt is indeed shelling out to `xdg-open` for this interaction. This may explain the SSO/Google login issues, as I have `xdg-open` in my `$PATH` but other users may not.

Reviewed-by: tadfisher <tadfisher@users.noreply.github.com>
