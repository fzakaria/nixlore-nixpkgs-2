From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Mon, 18 Sep 2023 15:20:11 +0000
Message-ID: <246115.rc1328892472@nixpkgs.nixlore.dev>
In-Reply-To: <246115.rc1328834531@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.rc1328834531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1328892472
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/libconfig/test/comprehensive/expected.txt b/pkgs/pkgs-lib/formats/libconfig/test/comprehensive/expected.txt

libconfigs `config_write_file` function does seem to pretty print by default. I think this would be easy to do in the rust program as well, if we want to avoid piping stuff through several binaries? Not keen on doing FFI.

Would it be okay to add as an argument to the format options, like `pkgs.formats.libconfig { pretty = true; }`?
