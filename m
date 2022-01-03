From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: assh: fails to build on aarch64-darwin
Date: Mon, 03 Jan 2022 19:40:24 +0000
Message-ID: <148365.c1004313260@nixpkgs.nixlore.dev>
In-Reply-To: <148365@nixpkgs.nixlore.dev>
References: <148365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148365#issuecomment-1004313260
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's related to https://github.com/shirou/gopsutil/issues/976 and [updating the Go dependencies for `assh`](https://github.com/moul/assh/commit/19cf2fc158ecb532679442558f32c426d92373c5) fixes this for me.

Created a branch where I switched to that commit (can't get the patch to apply cleanly for some reason): https://github.com/NixOS/nixpkgs/compare/master...austinbutler:assh-gopsutil

If I can get the patch working will create a PR.
