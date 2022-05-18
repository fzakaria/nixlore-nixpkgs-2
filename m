From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hedgedoc: Set StateDirectory to workDir and uploadsPath
Date: Wed, 18 May 2022 18:17:08 +0000
Message-ID: <172824.c1130350412@nixpkgs.nixlore.dev>
In-Reply-To: <172824@nixpkgs.nixlore.dev>
References: <172824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172824#issuecomment-1130350412
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is wrong. `StateDirectory` only accepts paths relative to `/var/lib`
