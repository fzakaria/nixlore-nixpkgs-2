From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.imgaug: remove
Date: Fri, 21 Jul 2023 13:40:16 +0000
Message-ID: <242752.c1645607554@nixpkgs.nixlore.dev>
In-Reply-To: <242752@nixpkgs.nixlore.dev>
References: <242752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242752#issuecomment-1645607554
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately there are still quite a few packages that depends on imgaug.
Not sure what to do in that case.
https://github.com/PaddlePaddle/PaddleOCR/blob/b13f99607653c220ba94df2a8650edac086b0f37/requirements.txt
PaddleOCR is quite relevant in the ocr space unfortunately.
If you have ideas for workaround, I'd be happy to try them.
