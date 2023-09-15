From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: protect wildcards in flags
Date: Fri, 15 Sep 2023 02:49:50 +0000
Message-ID: <255208.c1720411071@nixpkgs.nixlore.dev>
In-Reply-To: <255208@nixpkgs.nixlore.dev>
References: <255208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255208#issuecomment-1720411071
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`test/make-binary-wrapper/cross.nix` [is failing on `aarch64-linux`](https://logs.ofborg.org/?key=nixos/nixpkgs.255208&attempt_id=97109858-20a7-4483-9df5-55161f228333) per OfBorg, but I don't see how I could have caused this. Is this a known issue with that architecture?
