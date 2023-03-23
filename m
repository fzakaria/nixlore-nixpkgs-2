From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "release.nix: don't block on aarch64-darwin bootstrap tools"
Date: Thu, 23 Mar 2023 11:52:24 +0000
Message-ID: <221480.c1481054989@nixpkgs.nixlore.dev>
In-Reply-To: <221480@nixpkgs.nixlore.dev>
References: <221480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221480#issuecomment-1481054989
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this! It should indeed be fixed now, because #202347 landed on master. The regular Hydra trunk build is green, but I forgot where to check this release stuff for Darwin.
