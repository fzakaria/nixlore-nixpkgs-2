From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password-gui: fix crash opening file selector
Date: Wed, 28 Sep 2022 09:45:50 +0000
Message-ID: <192370.c1260658723@nixpkgs.nixlore.dev>
In-Reply-To: <192370@nixpkgs.nixlore.dev>
References: <192370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192370#issuecomment-1260658723
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just looking at the changes, haven't tested anything - isn't this double wrapped now, between `makeWrapper` and `wrapGAppsHook`? I think it would now need to use `gappsWrapperArgs` instead.
