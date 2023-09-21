From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: define default C&C++ versions for compilers
Date: Thu, 21 Sep 2023 00:33:15 +0000
Message-ID: <255979.c1728594487@nixpkgs.nixlore.dev>
In-Reply-To: <255979@nixpkgs.nixlore.dev>
References: <255979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255979#issuecomment-1728594487
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw, just for information, but the default c++ version on darwin is 11
cf the errors I was getting trying to compile onnx without specifying anything
https://github.com/onnx/onnx/issues/5579#issuecomment-1716179816
Just to say that the impact on darwin might not be trivial.
