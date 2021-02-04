From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goimapnotify: patch sh with /bin/sh
Date: Thu, 04 Feb 2021 18:05:20 +0000
Message-ID: <111844.c773501259@nixpkgs.nixlore.dev>
In-Reply-To: <111844@nixpkgs.nixlore.dev>
References: <111844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111844#issuecomment-773501259
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's better to patch the shell with `${runtimeShell}` (or any path in the nix store) for purity.
