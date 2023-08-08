From: "dritter" <dritter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: add update script
Date: Tue, 08 Aug 2023 07:05:48 +0000
Message-ID: <247573.c1669026462@nixpkgs.nixlore.dev>
In-Reply-To: <247573@nixpkgs.nixlore.dev>
References: <247573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247573#issuecomment-1669026462
X-GitHub-Login: dritter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ha! I was not aware of `nix-update`. Thanks. I only knew about [nixpkgs-update](https://github.com/ryantm/nixpkgs-update). My initial motivation for this PR was to have an easy automatable update script for packages that are not covered by `nixpkgs-update`.

I see it works if I point `nix-update` to the github blender mirror:
```
nix-update blender --url https://github.com/blender/blender --commit
```
