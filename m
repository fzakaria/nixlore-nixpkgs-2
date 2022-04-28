From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gnumake:_move_$out/include/gnumake.h_to_dev_out?= =?utf-8?q?put,_remove_default_in=E2=80=A6?=
Date: Thu, 28 Apr 2022 09:16:22 +0000
Message-ID: <170712.c1111959089@nixpkgs.nixlore.dev>
In-Reply-To: <170712@nixpkgs.nixlore.dev>
References: <170712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170712#issuecomment-1111959089
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be nice to have some more context – what triggered this change, why does make care about include directories in the first place, …

1. https://github.com/mirror/make/blob/5690084634b507ad7427589a9525eca05d15eb4f/src/read.c#L111
2. https://github.com/mirror/make/blob/5690084634b507ad7427589a9525eca05d15eb4f/src/read.c#L2934
3. https://github.com/mirror/make/blob/5690084634b507ad7427589a9525eca05d15eb4f/src/main.c#L3250
4. ???
