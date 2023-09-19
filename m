From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.onnx: use c++14 on darwin
Date: Tue, 19 Sep 2023 16:32:24 +0000
Message-ID: <256118.c1726045522@nixpkgs.nixlore.dev>
In-Reply-To: <256118@nixpkgs.nixlore.dev>
References: <256118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256118#issuecomment-1726045522
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This time, ofborg on darwin is succeeding.

I've just checked as well, onnxruntime for example is compiled with c++17 by default.
At some point c++ will have to be upgraded to 17 to prevent incompatibilities.
https://github.com/microsoft/onnxruntime/blob/main/cmake/CMakeLists.txt#L42
