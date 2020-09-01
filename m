From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: add oci-seccomp-bpf-hook
Date: Tue, 01 Sep 2020 10:51:21 +0000
Message-ID: <96761.c684764775@nixpkgs.nixlore.dev>
In-Reply-To: <96761@nixpkgs.nixlore.dev>
References: <96761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96761#issuecomment-684764775
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I focused on the `programs.bcc` part and didn't comment on this:
> 
> > Do we wanna make it optional?
> 
> I'd be in favour of making it optional.

Sounds good, changed the implementation to only modify the config if the hook is enabled.
