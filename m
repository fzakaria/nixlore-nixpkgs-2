From: "tulilirockz" <tulilirockz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnv mounts /nix/store read-only and prevents FHS-installers from running.
Date: Sun, 18 Aug 2024 17:28:58 +0000
Message-ID: <239017.c2295333679@nixpkgs.nixlore.dev>
In-Reply-To: <239017@nixpkgs.nixlore.dev>
References: <239017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239017#issuecomment-2295333679
X-GitHub-Login: tulilirockz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also makes it so if you want to have a persistent partition in `/nix/persist` for impermanence any programs that use this FHS function will not work properly (e.g.: Steam errors out due to RO filesystem)
