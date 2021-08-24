From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/append-initrd-secrets: fix shebang
Date: Tue, 24 Aug 2021 13:41:28 +0000
Message-ID: <135556.c904653318@nixpkgs.nixlore.dev>
In-Reply-To: <135556@nixpkgs.nixlore.dev>
References: <135556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135556#issuecomment-904653318
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this commit landed:
https://github.com/NixOS/nixpkgs/commit/4df44299d65029ccc7b08d8b5d2008f63362e074#diff-b636d2e49e098b09a6f1b276ad981f0772cc9f93b23c3d23b3bdff54cd8fb287

On `nixos-rebuild switch`, would error as:
https://gist.github.com/superherointj/5c2a8574e63366f2c4df4cf3506ee0f3

On reversing commit problem is gone.

Update: Problem is gone but I'm unsure on why.
