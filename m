From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] electron: add passthru.exec & remove bin/electron symlink on darwin
Date: Wed, 03 Aug 2022 22:22:40 +0000
Message-ID: <185050.c1204544270@nixpkgs.nixlore.dev>
In-Reply-To: <185050@nixpkgs.nixlore.dev>
References: <185050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185050#issuecomment-1204544270
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are around 30 other packages which use `makeWrapper ${electron}/bin/electron $out/bin/${pname} ...` but were not patched to read `makeWrapper ${electron.exec} $out/bin/${pname} ...`. Is this intentional?
