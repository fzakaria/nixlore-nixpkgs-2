From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.ppx_deriving: 4.5 -> 5.1 and related changes
Date: Thu, 07 Jan 2021 09:53:23 +0000
Message-ID: <108137.c756010763@nixpkgs.nixlore.dev>
In-Reply-To: <108137@nixpkgs.nixlore.dev>
References: <108137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108137#issuecomment-756010763
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change to `ppx_tools_versioned` has been merged as a8be20b31c12df8f1d276359478e293e2083554b.
The changes to `bisect_ppx`, `bitstring`, and `lwt_ppx` are no longer needed (due to #108026, #108301, and #108373).
