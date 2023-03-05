From: "AgathaSorceress" <AgathaSorceress@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: request: `pkgs.formats.kdl` to support applications adopting KDL config language
Date: Sun, 05 Mar 2023 21:32:14 +0000
Message-ID: <198655.c1455212806@nixpkgs.nixlore.dev>
In-Reply-To: <198655@nixpkgs.nixlore.dev>
References: <198655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198655#issuecomment-1455212806
X-GitHub-Login: AgathaSorceress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have written a program that converts JSON to KDL [here](https://github.com/AgathaSorceress/json2kdl)
In theory, the only things left are:
- adding `json2kdl` to nixpkgs
- adding a KDL format in [pkgs-lib/formats.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/pkgs-lib/formats.nix) similar to the YAML one
