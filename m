From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker running sh command inside a podman container do not return to prompt
Date: Fri, 18 Nov 2022 15:13:07 +0000
Message-ID: <201630.c1320158389@nixpkgs.nixlore.dev>
In-Reply-To: <201630@nixpkgs.nixlore.dev>
References: <201630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201630#issuecomment-1320158389
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, you mean the prompt of the podman created `docker` container, not the `node` container

yes I tried it and I stay within the `docker` container on nixos-unstable as you desire. Either it's a podman update thing or something in the nixos configuration that has been fixed already.
Are you able to try out unstable or wait for 22.11?
