From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rclone 1.63.0 on aarch64-darwin
Date: Wed, 05 Jul 2023 17:21:25 +0000
Message-ID: <241706.c1622177738@nixpkgs.nixlore.dev>
In-Reply-To: <241706@nixpkgs.nixlore.dev>
References: <241706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241706#issuecomment-1622177738
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It happens because go-m1cpu<0.1.6, doesn't handle when building with macOS SDK >= 12.0
It was already fixed in upstream https://github.com/rclone/rclone/pull/7099. I think we can add a patch with it.
