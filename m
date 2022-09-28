From: "poschi3" <poschi3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FR: oci-containers.nix should fetch latest version of a container when :latest tag is selected
Date: Wed, 28 Sep 2022 17:53:32 +0000
Message-ID: <172765.c1261266588@nixpkgs.nixlore.dev>
In-Reply-To: <172765@nixpkgs.nixlore.dev>
References: <172765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172765#issuecomment-1261266588
X-GitHub-Login: poschi3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May be `--pull=newer` might be a better option. From [Podman documentation](https://docs.podman.io/en/latest/markdown/podman-run.1.html#pull-policy):
* **always**: Always pull the image and throw an error if the pull fails.
* **newer**: Pull if the image on the registry is newer than the one in the local containers storage. An image is considered to be newer when the digests are different. Comparing the time stamps is prone to errors. Pull errors are suppressed if a local image was found.
