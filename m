From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "cimg: 3.2.0 -> 3.2.1"
Date: Sun, 19 Feb 2023 15:00:05 +0000
Message-ID: <217118.c1436011139@nixpkgs.nixlore.dev>
In-Reply-To: <217118@nixpkgs.nixlore.dev>
References: <217118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217118#issuecomment-1436011139
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lilyinstarlight Per your discussion in Matrix, can you just confirm that reverting is the best way to go here? Or should we try to upgrade everything? Definitely seems reverting is the best thing to do right now because of the failures, but just wanna make sure.

Upgrade and leave gmic-qt broken. It's already broken and upgrading doesn't fix it or make the situation worse really, so probably better than a revert (apologies for being unclear)
