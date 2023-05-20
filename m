From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: fix file picker crashing
Date: Sat, 20 May 2023 20:25:38 +0000
Message-ID: <233077.r1435444026@nixpkgs.nixlore.dev>
In-Reply-To: <233077@nixpkgs.nixlore.dev>
References: <233077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233077#pullrequestreview-1435444026
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change looks good to me, although it didn't crash for me before, probably because I use GNOME desktop, so I didn't verify it's actually fixed now.

Seeing that `tor-browser-bundle-bin` also doesn't have `wrapGAppsHook` do you have the same issue there?

Reviewed-by: felschr <felschr@users.noreply.github.com>
