From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocm-runtime-ext: init at 3.5.1
Date: Thu, 16 Jul 2020 12:53:59 +0000
Message-ID: <93193.c659391385@nixpkgs.nixlore.dev>
In-Reply-To: <93193@nixpkgs.nixlore.dev>
References: <93193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93193#issuecomment-659391385
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have update this PR so that `rocm-runtime-ext` will be picked up by either setting `ROCR_EXT_DIR` (as before) or adding `rocm-runtime-ext` to `hardware.opengl.extraPackages`.
