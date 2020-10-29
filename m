From: "theduke" <theduke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bug: fix libnvidia-container build
Date: Thu, 29 Oct 2020 16:33:20 +0000
Message-ID: <101665.c718872735@nixpkgs.nixlore.dev>
In-Reply-To: <101665@nixpkgs.nixlore.dev>
References: <101665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101665#issuecomment-718872735
X-GitHub-Login: theduke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, on second look, the current nvidia-docker derivation is really outdated. 

How it works has changed a bit and the currently used versions are  old.
It no longer uses a fork of `runc` but just a wrapper. Also hook repository was renamed to `nvidia-container-toolkit`. 

I'm working on updating it. 
I have something that builds, but it's not able to start containers with GPU access yet. 
I'd appreciate some discussion via IRC if anyone wants to work on this together.
