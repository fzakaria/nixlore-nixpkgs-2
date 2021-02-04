From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s doesn't work with unified cgroups and the docker runtime
Date: Thu, 04 Feb 2021 00:53:05 +0000
Message-ID: <111835.c772940691@nixpkgs.nixlore.dev>
In-Reply-To: <111835@nixpkgs.nixlore.dev>
References: <111835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111835#issuecomment-772940691
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the title to be more specific, since my actual errors are coming from using k3s with `services.k3s.docker = true;`, and the error is specifically about kubelet and docker's cgroup driver mismatching.

I see that the unified cgroup PR did disable unified cgroups in the k3s module, so that probably should work before adding in the docker runtime.
I need to do a little more investigation here.
