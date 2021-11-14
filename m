From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildOcaml: rename `name` to `pname`
Date: Sun, 14 Nov 2021 12:26:02 +0000
Message-ID: <143994.c968281167@nixpkgs.nixlore.dev>
In-Reply-To: <143994@nixpkgs.nixlore.dev>
References: <143994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143994#issuecomment-968281167
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke evaluation (e.g., of ` ocaml-ng.ocamlPackages_4_02.async_rpc_kernel`)· Please revert.
