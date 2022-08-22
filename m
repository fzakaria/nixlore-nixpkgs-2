From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: scp to non NixOS host not possible
Date: Mon, 22 Aug 2022 07:42:03 +0000
Message-ID: <187589.c1221973444@nixpkgs.nixlore.dev>
In-Reply-To: <187589@nixpkgs.nixlore.dev>
References: <187589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187589#issuecomment-1221973444
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis From my understanding `podman` tries to execute the `podman` command via ssh on the remote machine. I wonder if this call is modified by NixOS patching.
