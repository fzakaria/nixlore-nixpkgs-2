From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost182: init at 1.82.0
Date: Mon, 24 Apr 2023 17:36:40 +0000
Message-ID: <227057.c1520572179@nixpkgs.nixlore.dev>
In-Reply-To: <227057@nixpkgs.nixlore.dev>
References: <227057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227057#issuecomment-1520572179
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright I've found the actual script that fails, it is [`bootstrap.sh`](https://github.com/boostorg/build/blob/9f488e003a568dffe0caed05d86ed6f1a8f8c7f3/bootstrap.sh#L13) in the `build/` subdirectory/module not the repo top-level one.

Could this be an issue with submodule source not (yet?) having fully checked out?
