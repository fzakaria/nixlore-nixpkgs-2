From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker: 20.10.7 -> 20.10.8
Date: Tue, 10 Aug 2021 09:39:09 +0000
Message-ID: <132717.c895883861@nixpkgs.nixlore.dev>
In-Reply-To: <132717@nixpkgs.nixlore.dev>
References: <132717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132717#issuecomment-895883861
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is the best way to resolve the problem in nix. We need `1.4.x` for the sake of docker, but support for go modules was only introduced in 1.5.0, hence the extra derivation. Would appreciate pointers if this isn't the best way to solve it, e.g. if we can not expose 1.4 at all beyond docker :)

Once docker 21.x is out we can drop `containerd_1_4`.
