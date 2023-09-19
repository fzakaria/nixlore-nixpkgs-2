From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: define default C&C++ versions for compilers
Date: Tue, 19 Sep 2023 10:04:17 +0000
Message-ID: <255979.c1725202026@nixpkgs.nixlore.dev>
In-Reply-To: <255979@nixpkgs.nixlore.dev>
References: <255979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255979#issuecomment-1725202026
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix some of the troubles we had with onnx, protobuf and abseil.
I'll make the relevant changes once this is merged (we don't need to override the cxx version anymore after this).
