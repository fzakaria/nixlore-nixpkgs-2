From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/podman: Fix AppArmor support
Date: Thu, 09 Dec 2021 02:01:08 +0000
Message-ID: <146969.r827131007@nixpkgs.nixlore.dev>
In-Reply-To: <146969@nixpkgs.nixlore.dev>
References: <146969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146969#pullrequestreview-827131007
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Writing and importing `scratchimg.tar` was a workaround for an issue with `podman`, we've reverted to piping directly into `podman` in the other tests so please update these also.
