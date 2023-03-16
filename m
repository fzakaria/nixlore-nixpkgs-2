From: "Avi-D-coder" <Avi-D-coder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-docker error: "ldconfig failed with error code: 1: unknown"
Date: Thu, 16 Mar 2023 00:57:21 +0000
Message-ID: <173953.c1471109829@nixpkgs.nixlore.dev>
In-Reply-To: <173953@nixpkgs.nixlore.dev>
References: <173953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173953#issuecomment-1471109829
X-GitHub-Login: Avi-D-coder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there any workarounds to this?
I'm still getting this issue.

I can use the ubuntu NVIDIA containers, but I cannot run a nix docker container built with `pkgs.dockerTools`, even if the container is just bash. 

```
docker: Error response from daemon: failed to create shim task: OCI runtime create failed: runc create failed: unable to start container process: error during container init: error running hook #0: error running hook: exit status 1, stdout: , stderr: nvidia-container-cli: ldcache error: process /nix/store/lp8qrhb6hs42jwbapzq20l05jf4kyicq-glibc-2.35-224-bin/bin/ldconfig failed with error code: 1: unknown.
```
