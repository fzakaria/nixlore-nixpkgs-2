From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudatoolkit: reintroduce version 11.7.0 to master
Date: Mon, 26 Sep 2022 00:51:50 +0000
Message-ID: <185557.c1257333158@nixpkgs.nixlore.dev>
In-Reply-To: <185557@nixpkgs.nixlore.dev>
References: <185557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185557#issuecomment-1257333158
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @aidalgol, I think you nailed it in https://github.com/NixOS/nixpkgs/pull/192958. IIRC the issue was that TensorRT's evaluation would break if `cudaVersion` was upgraded without editing TensorRT's derivation. But it looks like https://github.com/NixOS/nixpkgs/pull/192958 should fix that!
