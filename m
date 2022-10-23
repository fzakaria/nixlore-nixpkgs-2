From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mxu11x0: Update Source Hashes
Date: Sun, 23 Oct 2022 13:11:45 +0000
Message-ID: <195667.r1152308256@nixpkgs.nixlore.dev>
In-Reply-To: <195667@nixpkgs.nixlore.dev>
References: <195667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195667#pullrequestreview-1152308256
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sure enough these are the new hashes of these tarballs. Did anything 'meaningful' change or was this just a change in the compression?

To be more resilient against that, a further improvement would be to use `fetchzip` instead of `fetchurl`.

This is already an improvement, though, so LGTM.

Reviewed-by: raboof <raboof@users.noreply.github.com>
