From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: support building on darwin
Date: Mon, 10 Aug 2020 13:20:02 +0000
Message-ID: <94873.c671349709@nixpkgs.nixlore.dev>
In-Reply-To: <94873@nixpkgs.nixlore.dev>
References: <94873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94873#issuecomment-671349709
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be that `buildFlags` overrides `buildFlagsArray`? If yes addig your flags to `buildFlagsArray` should still keep the version
