From: "busti" <busti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation.oci-containers: --cidfile flag breaks podman containers running in rootless mode.
Date: Thu, 16 Feb 2023 16:29:58 +0000
Message-ID: <207050.c1433364419@nixpkgs.nixlore.dev>
In-Reply-To: <207050@nixpkgs.nixlore.dev>
References: <207050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207050#issuecomment-1433364419
X-GitHub-Login: busti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have gotten to a point where systemd is able to set-up the cidfile permissions correctly, but now podman fails to generate a uidmap. I don't want to let the work I put in go to waste, but I cannot be bothered to continue. This seems to be beyond what I am able to do.
If anyone want's to have a look at my progress, here is the branch I was experimenting on: https://github.com/busti/nixpkgs/tree/oci-cid-experimentation
