From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: Network interface lost after exiting from an attached container
Date: Tue, 13 Jul 2021 07:18:02 +0000
Message-ID: <130031.c878841766@nixpkgs.nixlore.dev>
In-Reply-To: <130031@nixpkgs.nixlore.dev>
References: <130031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130031#issuecomment-878841766
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's an issue with the network handling in the rootless (slirp) case. We probably should move this topic to the Podman repository: https://github.com/containers/podman/issues/new
