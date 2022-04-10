From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: 0.9.3 -> 0.10.0
Date: Sun, 10 Apr 2022 11:36:56 +0000
Message-ID: <167827.r937253249@nixpkgs.nixlore.dev>
In-Reply-To: <167827@nixpkgs.nixlore.dev>
References: <167827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167827#pullrequestreview-937253249
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> There is an incompatible ABI change in this release. New members were added to the avifDecoder and avifRGBImage structs. It is necessary to recompile your code.

Looks mostly fine for `staging`. We shouldn't depend on the ABI anyway.

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>
