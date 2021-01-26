From: "MatthewDaggitt" <MatthewDaggitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] agdaPackages.standard-library: 1.4 -> 1.5
Date: Tue, 26 Jan 2021 11:58:33 +0000
Message-ID: <110830.c767496277@nixpkgs.nixlore.dev>
In-Reply-To: <110830@nixpkgs.nixlore.dev>
References: <110830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110830#issuecomment-767496277
X-GitHub-Login: MatthewDaggitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Aha. This is because Relation.Binary.OrderMorphism has been deprecated and removed from std-lib's Everything.agda. As a consequence, we are no longer precompiling it; but on-demand compilation triggered by the categories library fails because of missing write permissions.

And after all that effort we went to have graceful deprecation of modules :cry: Sounds like we shouldn't remove the deprecated modules from `Everything.agda`?
