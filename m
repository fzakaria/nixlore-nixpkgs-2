From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New GCE NixOS images can't be listed
Date: Thu, 21 Mar 2024 15:21:09 +0000
Message-ID: <121789.c2012611406@nixpkgs.nixlore.dev>
In-Reply-To: <121789@nixpkgs.nixlore.dev>
References: <121789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121789#issuecomment-2012611406
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey y'all, I know this is an old issue, but I don't intend to necro idly here and would be happy to help with the effort.

Lately I've been doing a lot of work with GCE images and found the same things noted here in addition to some other requirements like [GCP marketplace base images being limited to "supported" images](https://cloud.google.com/marketplace/docs/partners/vm/build-vm-image#create_the_base_product_vm) which it sounds like they're blessed in some way by GCP.

I infer that there's probably two paths forward here:

- Engage with Google/GCP somehow to learn what requirements, if any, there are to get NixOS endorsed as a supported public image. We're already part of the way there by having automation publish new images into GCP, so I would _guess_ that maybe they have some other requirements like vuln scanning maybe? But that's only a guess.
- Engage with other distro maintainers like @bryanasdev000 noted to get an idea about the process. Debian and Ubuntu sound like reasonable places to start?

The easiest next steps would be if somebody has connections with maintainers in other distros that are in the supported OS list or connections at GCP to try and kickstart the conversations. I don't have either, so I'll wait a little while to see if anybody does, and if not, we can start a thread somewhere (mailing list, etc.) to at least learn about what the requirements are.
