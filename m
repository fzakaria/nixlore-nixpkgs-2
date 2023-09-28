From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.{onnxconverter-common,skl2onnx}: unpin protobuf
Date: Thu, 28 Sep 2023 12:40:20 +0000
Message-ID: <256603.c1739081766@nixpkgs.nixlore.dev>
In-Reply-To: <256603@nixpkgs.nixlore.dev>
References: <256603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256603#issuecomment-1739081766
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the tricky thing. skl2onnx depends on onnx and onnxconverter-common. And onnxconverter-common also depends on onnx.
