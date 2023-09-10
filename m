From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.onnx: 1.14.0 -> 1.14.1
Date: Sun, 10 Sep 2023 14:51:39 +0000
Message-ID: <254303.c1712834935@nixpkgs.nixlore.dev>
In-Reply-To: <254303@nixpkgs.nixlore.dev>
References: <254303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254303#issuecomment-1712834935
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mmcv breakage is because of the protobuf upgrade that happened previously.
easyocr seems to be the same reason (tested on darwin).

I've opened an issue upstream to ask them to upgrade to protobuf 4.x.
https://github.com/onnx/onnx/issues/5579

I think this is ready to merge.
