From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: distrobox: Using the GPU inside the container with `--nvidia` does not work
Date: Fri, 20 Jun 2025 16:00:31 +0000
Message-ID: <241316.c2992140241@nixpkgs.nixlore.dev>
In-Reply-To: <241316@nixpkgs.nixlore.dev>
References: <241316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241316#issuecomment-2992140241
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sash-a ah, okay. I see, when you said `And with podman I see:` I thought that you were getting this error with bare podman, not with podman as a distrobox backend. This makes more sense to me now. Thanks!

When I find some time I'll have a look, distrobox might be assuming something about the system that does not hold in the NixOS case.
