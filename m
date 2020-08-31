From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: add oci-seccomp-bpf-hook
Date: Mon, 31 Aug 2020 12:45:41 +0000
Message-ID: <96761.c683755566@nixpkgs.nixlore.dev>
In-Reply-To: <96761@nixpkgs.nixlore.dev>
References: <96761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96761#issuecomment-683755566
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The 20.09 branch off is very soon, I'd like to leave this until after. We can backport it if we do go ahead with it.

Sounds good. Do we wanna make it optional? 

I'm still not sure if we need something like `programs.bcc.enable = true;`, but I tested it in `nixos-shell` and the current patch worked there.
