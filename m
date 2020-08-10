From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmscon: 8 -> unstable-2018-09-07
Date: Mon, 10 Aug 2020 14:23:41 +0000
Message-ID: <94701.c671386524@nixpkgs.nixlore.dev>
In-Reply-To: <94701@nixpkgs.nixlore.dev>
References: <94701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94701#issuecomment-671386524
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks good, so long as @peterhoeg did (3) deliberately.

Yep. `libtsm` is now built with cmake that handles this for us (and besides `configureFlags` have no effect on cmake)

> Also, perhaps add to meta.description a variation of "Updated fork of KMSCon, a KMS/DRM based system console" to clarify that this is no longer an "official" work...?

We change upstream every now and then which normally isn't reflected in the description as it doesn't really add much.
