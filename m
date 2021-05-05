From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New GCE NixOS images can't be listed
Date: Wed, 05 May 2021 15:11:01 +0000
Message-ID: <121789.c832768153@nixpkgs.nixlore.dev>
In-Reply-To: <121789@nixpkgs.nixlore.dev>
References: <121789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121789#issuecomment-832768153
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bryanasdev000 for context, there are 3 places where images are stored:

- `gs://nixos-images` (mostly old ones)
- `gs://nixos-cloud-images` (apparently now deprecated)
- `nixos-cloud` (no bucket here)

Seems like the switch `nixos-images` -> `nixos-cloud-images` happened in b894dd8b821 (3 years ago).
