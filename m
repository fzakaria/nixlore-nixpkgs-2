From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFHSEnv: disable multiArch by default
Date: Sat, 06 Jan 2024 11:46:38 +0000
Message-ID: <240860.c1879654592@nixpkgs.nixlore.dev>
In-Reply-To: <240860@nixpkgs.nixlore.dev>
References: <240860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240860#issuecomment-1879654592
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSamus not that I know of other than to be explicit about it.

The `null` hack is no longer required/should be replaced by `multiArch`. I tried replacing all usages but may have missed one.
