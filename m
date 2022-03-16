From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 0.60.3 -> 0.61.2
Date: Wed, 16 Mar 2022 08:27:43 +0000
Message-ID: <154833.c1068860237@nixpkgs.nixlore.dev>
In-Reply-To: <154833@nixpkgs.nixlore.dev>
References: <154833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154833#issuecomment-1068860237
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we will need [this patch](https://gitlab.gnome.org/GNOME/gcr/-/commit/b3ca1d02bb0148ca787ac4aead164d7c8ce2c4d8) for gcr.

For `Function does not take positional arguments.` we are thinking of patching meson with https://github.com/mesonbuild/meson/commit/022c0357ae4cd6c1d7e9a0f3a2672ba410a71fa2, some discussion happens in #164266.
