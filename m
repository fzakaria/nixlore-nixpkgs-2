From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cura: 4.7.1 -> 4.8.0
Date: Thu, 03 Dec 2020 17:12:31 +0000
Message-ID: <103941.r544185144@nixpkgs.nixlore.dev>
In-Reply-To: <103941@nixpkgs.nixlore.dev>
References: <103941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103941#pullrequestreview-544185144
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

From my point of view, the only thing missing here is removing the two lines in the `libnest2d` package.

I can also reproduce the segfaults with cura 4.7.0 (it segfaults after exiting).  This *should* be fixed at some point, but not in this PR.

Reviewed-by: gebner <gebner@users.noreply.github.com>
