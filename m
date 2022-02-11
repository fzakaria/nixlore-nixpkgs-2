From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Fri, 11 Feb 2022 09:09:47 +0000
Message-ID: <158486.c1036003569@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1036003569
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*   Add input parameter `withouSuid` that defaults to `true` and pass `--without-suid` to `mconfig` to enable non-suid build to run containers.
    This parameter will be `overwrite` to `false` in the NixOS module `programs.singularity`.

*   Add the man page output.
