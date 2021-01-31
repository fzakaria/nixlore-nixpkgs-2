From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tageditor: init at 3.3.10, tagparser: init at 9.4.0
Date: Sun, 31 Jan 2021 08:55:30 +0000
Message-ID: <107167.c770349048@nixpkgs.nixlore.dev>
In-Reply-To: <107167@nixpkgs.nixlore.dev>
References: <107167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107167#issuecomment-770349048
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It runs fine.

Please replace `stdenv.lib` with `pkgs.lib`.

> Warning: `stdenv.lib` is deprecated and will be removed in the next release. Please use `pkgs.lib` instead. For more information see https://github.com/NixOS/nixpkgs/issues/108938
