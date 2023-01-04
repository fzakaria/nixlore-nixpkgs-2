From: "Trundle" <Trundle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: 3.49.0 -> 3.50.2
Date: Wed, 04 Jan 2023 21:03:21 +0000
Message-ID: <208883.c1371415462@nixpkgs.nixlore.dev>
In-Reply-To: <208883@nixpkgs.nixlore.dev>
References: <208883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208883#issuecomment-1371415462
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for doing this! `python3Packages.pulumi` can be fixed by updating the dependency substitution, see https://github.com/Trundle/nixpkgs/commit/5492024e932ab77d4950d6c74e5c5af594089fa6

For skipping tests, we already have a mechanism in this package: you can add them to the `disabledTests` attribute https://github.com/NixOS/nixpkgs/blob/981963240aba52ba3c974b1fd370ff9760b71f66/pkgs/tools/admin/pulumi/default.nix#L49-L52
