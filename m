From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: fcitx5-skk
Date: Sat, 26 Nov 2022 06:35:58 +0000
Message-ID: <167872.c1327991925@nixpkgs.nixlore.dev>
In-Reply-To: <167872@nixpkgs.nixlore.dev>
References: <167872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167872#issuecomment-1327991925
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR is wellcome.

What is `ENABLE_QT` for? Is it involved in fcitx5-qt?

gcc is not necessary in `nativeBuildInputs` because it is always here and someone may want to use other compiler such as clang.
