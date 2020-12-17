From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: fix python bindings
Date: Thu, 17 Dec 2020 00:06:48 +0000
Message-ID: <106972.r554183733@nixpkgs.nixlore.dev>
In-Reply-To: <106972@nixpkgs.nixlore.dev>
References: <106972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106972#pullrequestreview-554183733
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

With this PR cv2.UMat is now indeed available with `nix-shell -p python3 python3Packages.opencv4 --run python3`

Reviewed-by: jansol <jansol@users.noreply.github.com>
