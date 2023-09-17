From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpod: init at 0.4.1
Date: Sun, 17 Sep 2023 20:55:10 +0000
Message-ID: <251858.c1722566708@nixpkgs.nixlore.dev>
In-Reply-To: <251858@nixpkgs.nixlore.dev>
References: <251858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251858#issuecomment-1722566708
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > did you use it with docker provider?
> 
> Yes, it has been working well (note: I use `DOCKER_PATH=podman`)
> 
> > it is working because the binary is linked statically to the libc.
> 
> Cgo is disabled, so no libc involved
 It is working now correctly on my side. Can we merge this? 
@maxbrunet did you push the PR in ready for review thread? (https://discourse.nixos.org/t/prs-ready-for-review/3032)
