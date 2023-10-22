From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iproute2: Remove import from derivation
Date: Sun, 22 Oct 2023 16:39:24 +0000
Message-ID: <242453.c1774139790@nixpkgs.nixlore.dev>
In-Reply-To: <242453@nixpkgs.nixlore.dev>
References: <242453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242453#issuecomment-1774139790
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Second thought, it was using `fileContents` for a reason: you can simply do `environment.etc."iproute2/rt_protos".text = "something"` to append lines to the file content.
