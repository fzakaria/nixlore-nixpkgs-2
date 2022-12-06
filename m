From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-with-addons: fix not found liblua.so
Date: Tue, 06 Dec 2022 14:08:42 +0000
Message-ID: <204642.c1339444207@nixpkgs.nixlore.dev>
In-Reply-To: <204642@nixpkgs.nixlore.dev>
References: <204642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204642#issuecomment-1339444207
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is another possible solution for this issue. You can use `patchelf` in the fixup phase of `fcitx5-lua` to add lua into its rpath. This method can avoid to edit nix wrapper if it can work correctly.

IMO, this method is better.
