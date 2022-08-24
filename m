From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gomod2nix: init at 1.3.0
Date: Wed, 24 Aug 2022 01:56:56 +0000
Message-ID: <188035.c1225082273@nixpkgs.nixlore.dev>
In-Reply-To: <188035@nixpkgs.nixlore.dev>
References: <188035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188035#issuecomment-1225082273
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest moving all of these files into `pkgs/build-support/go` with the other `go` builders so we don't need to add new paths for codeowners/labels.
