From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Include support for rootless container and user creation in oci-containers
Date: Mon, 15 Feb 2021 12:51:38 +0000
Message-ID: <112902.c779204059@nixpkgs.nixlore.dev>
In-Reply-To: <112902@nixpkgs.nixlore.dev>
References: <112902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112902#issuecomment-779204059
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, maybe this feature could help us here:
> [containers/podman#7778](https://github.com/containers/podman/issues/7778)
> 
> > > But would it be a problem to have this only for Podman?
> > 
> > 
> > No, but no other options are only supported by one backend at the moment. Ideally we'd only have options compatible with both.
> 
> I think this is a blocker for now.

I didn't understand in this case how it would look if I used two replicas of the same container, would they conflict with the volume's UID?

And I understood about the docker issue, it would be, at first, an exclusive feature of the podman.

I will run some tests with the rootless docker.
