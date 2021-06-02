From: "sekunho" <sekunho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tensorflow 2.4 depends on h5py 2.10 but is packaged with h5py 3.2
Date: Wed, 02 Jun 2021 03:02:08 +0000
Message-ID: <124599.c852677376@nixpkgs.nixlore.dev>
In-Reply-To: <124599@nixpkgs.nixlore.dev>
References: <124599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124599#issuecomment-852677376
X-GitHub-Login: sekunho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The restriction of being unable to have multiple versions for Python packages when nix supports it is a bit inconvenient, and unreliable. Since problems like this can appear in the future where a dependency has to be pinned to a specific version, but isn't. I don't really know how things are under the hood though. I'm fairly new to using nix for packaging things.
