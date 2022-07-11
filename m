From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_enarx: init at 5.19-rc5-enarx-5
Date: Mon, 11 Jul 2022 11:46:17 +0000
Message-ID: <181081.c1180310055@nixpkgs.nixlore.dev>
In-Reply-To: <181081@nixpkgs.nixlore.dev>
References: <181081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181081#issuecomment-1180310055
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note, that I've tried packaging the patch-set itself as well https://github.com/NixOS/nixpkgs/commit/924c3b56cd179d0d33ba3701d74b995290894cee, however actually using it would require the exact kernel version it's based on and AMD, unfortunately, base their patches on `rc` versions of the kernel
