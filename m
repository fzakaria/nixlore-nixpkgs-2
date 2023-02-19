From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "cimg: 3.2.0 -> 3.2.1"
Date: Sun, 19 Feb 2023 13:22:23 +0000
Message-ID: <217118.c1435988309@nixpkgs.nixlore.dev>
In-Reply-To: <217118@nixpkgs.nixlore.dev>
References: <217118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217118#issuecomment-1435988309
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe it is better to leave the master branch in a consistent, buildable state. After that, we can do all the experimentation we need.

Someone from Matrix noted that anytime CImg is updated, gmic _&_ gmic-qt should be upgraded in lock-step or there will almost certainly be issues. For this reason, I'd agree that it likely _should_ be backed out even if I like to see upgrades trickle in.
