From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gitlab-runner`s are broken using podman's docker socket
Date: Sat, 25 Dec 2021 14:26:38 +0000
Message-ID: <151108.c1001024457@nixpkgs.nixlore.dev>
In-Reply-To: <151108@nixpkgs.nixlore.dev>
References: <151108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151108#issuecomment-1001024457
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another possibility to solve this would be to change the `podman` module to make the socket accessible to the `docker` group if `dockerSocket.enable = true;`.

This would make podman even more a drop in replacement for docker.
