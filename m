From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackage.ppx_deriving: fix build with ocaml 4.07
Date: Wed, 02 Mar 2022 10:56:37 +0000
Message-ID: <162421.r897414288@nixpkgs.nixlore.dev>
In-Reply-To: <162421@nixpkgs.nixlore.dev>
References: <162421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162421#pullrequestreview-897414288
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This wrongly makes recent versions of `ppx_deriving` depend on `ounit`.
