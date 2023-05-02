From: "somasis" <somasis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackneyed: backport ImageMagick 7 support
Date: Tue, 02 May 2023 03:03:32 +0000
Message-ID: <226358.c1530802973@nixpkgs.nixlore.dev>
In-Reply-To: <226358@nixpkgs.nixlore.dev>
References: <226358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226358#issuecomment-1530802973
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hum this patch does not seem to belong to any branch, so it could disappear at any time, and it seems like it has disappeared at least once in the past. Could you ask upstream to merge it so it can be downloaded reliably in the future?

It's on the `master` branch, though? I was just using `fetchpatch` because it seems like it will be included in the next tagged version of hackneyed, since development only happens on one branch of the repository. Would it be better to just download it to the package directory?
