From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: init at nightly-2020-11-30
Date: Sun, 10 Jan 2021 02:46:52 +0000
Message-ID: <105433.c757403427@nixpkgs.nixlore.dev>
In-Reply-To: <105433@nixpkgs.nixlore.dev>
References: <105433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105433#issuecomment-757403427
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `LD_LIBRARY_PATH` to `${vulkan-loader}/lib` at runtime solves this error, see https://github.com/gfx-rs/wgpu-rs/issues/332.
A `patchelf --set-rpath` in postFixup should work as well.
