From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: create destination directory
Date: Tue, 21 Dec 2021 17:15:07 +0000
Message-ID: <151573.r837682955@nixpkgs.nixlore.dev>
In-Reply-To: <151573@nixpkgs.nixlore.dev>
References: <151573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151573#pullrequestreview-837682955
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks good to me! It makes sense that makeBinaryWrapper also creates the wrapper-folder when this happens in makeWrapper.

I'm noticing that the makeBinaryWrapper tests have not been triggered - so I guess OfBorg somehow has not been picking up on the change.

Reviewed-by: bergkvist <bergkvist@users.noreply.github.com>
