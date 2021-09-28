From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cve-bin-tool: unstable-2021-04-15 -> 2.2.1
Date: Tue, 28 Sep 2021 11:49:27 +0000
Message-ID: <138750.c929114482@nixpkgs.nixlore.dev>
In-Reply-To: <138750@nixpkgs.nixlore.dev>
References: <138750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138750#issuecomment-929114482
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here an example on disabling individual tests for python builds: https://github.com/NixOS/nixpkgs/blob/bdbded8cc1a2b8e324e8c8cfb9617aa6616b4ac6/pkgs/applications/backup/vorta/default.nix#L70-L85

`pytestCheckHook` needs to be in `checkInputs` for this to work.
