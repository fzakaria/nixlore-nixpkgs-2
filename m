From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Paddlepaddle init
Date: Mon, 14 Aug 2023 14:59:50 +0000
Message-ID: <243583.c1677500619@nixpkgs.nixlore.dev>
In-Reply-To: <243583@nixpkgs.nixlore.dev>
References: <243583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243583#issuecomment-1677500619
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: I'm working off this branch to get PaddleOCR packaged. See [my commits](https://github.com/NixOS/nixpkgs/compare/master...Avaq:nixpkgs:avaq/paddleocr) for the progress. At the time of writing, I have PaddleOCR working as a *python package* through which I got some text extraction using:

```python
from paddleocr import PaddleOCR

ocr = PaddleOCR(use_angle_cls=True, lang='en', show_log=False)
ocr.ocr('./ocr-test-image.jpg', cls=True)
```
