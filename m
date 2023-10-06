From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Fri, 06 Oct 2023 13:33:21 +0000
Message-ID: <255998.c1750690774@nixpkgs.nixlore.dev>
In-Reply-To: <255998@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#issuecomment-1750690774
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I rebased against `master` on September 24th, GitHub says it's mergeable.

My bad, the enormous number of rebuild comes from the change you made to protobuf.
Usually, the changes to protobuf are merged to `staging` as they trigger many rebuilds.
