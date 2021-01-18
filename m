From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 18 Jan 2021 13:50:59 +0000
Message-ID: <100655.c762263474@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-762263474
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it should be `soname-match:libGLESv2_*.so.*` instead of `soname:libGLESv2_*.so.*`. The way it is, it will search for a library with literal asterisks, and fail.

Should be fixed in https://gitlab.collabora.com/vivek/libcapsule/-/merge_requests/44 (but I doubt it matters, because your games are probably using "desktop OpenGL" rather than OpenGL|ES).
