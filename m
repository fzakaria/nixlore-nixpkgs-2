From: "reversebeginner" <reversebeginner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pritunl-client: 1.3.3467.51 -> 1.3.3474.95
Date: Fri, 24 Mar 2023 02:55:00 +0000
Message-ID: <222825.c1482179367@nixpkgs.nixlore.dev>
In-Reply-To: <222825@nixpkgs.nixlore.dev>
References: <222825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222825#issuecomment-1482179367
X-GitHub-Login: reversebeginner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot run the binary form Cachix with the following error:
```sh
exec: Failed to execute process: '/nix/store/g2mzjqvqz3i71b0r4bphp7r8kric1k05-pritunl-client-1.3.3474.95/bin/pritunl-client' the file could not be run by the operating system.
```

I can run the binary with `nix-build`, However the hash is different from the Cachix:
```sh
# Cachix
/nix/store/g2mzjqvqz3i71b0r4bphp7r8kric1k05-pritunl-client-1.3.3474.95

# nix-build
/nix/store/j7c9gs83z22wn74h8vkfs8s54bc3hph4-pritunl-client-1.3.3474.95
```

Not sure how to continue from this.
