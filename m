From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/disnix nixos/dysnomia: drop modules
Date: Thu, 11 Feb 2021 16:47:08 +0000
Message-ID: <110799.c777632997@nixpkgs.nixlore.dev>
In-Reply-To: <110799@nixpkgs.nixlore.dev>
References: <110799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110799#issuecomment-777632997
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding another voice to the discussion:

There is a wider issue of the status of the disnix ecosystem. It's been with Nix for over a decade as a production system for a few people, and also available to the general public as a project in an experimental status. Nix itself is often a barrier to entry, and Disnix only raises that bar higher. [I've used it to quickly develop and meet production needs under tight schedules for short-term projects, but have not been garner adoption for it or Nix into general usage for long-term deployments]. Nevertheless, having a Nix based service orchestration system available is valuable part of the design space to explore. There should be a wider discussion, perhaps moved to Discourse, about this.

I believe this removal was a premature. Marking it broken or disabled rather than a complete purge would have been more appropriate. I regularly review PRs and I either must have missed this or neglected to comment beforehand.

To move forward:
- Identify what issues should be resolved to restore Disnix/Dysnomia.
- Describe what is needed to make the Disnix ecosystem a first-class citizen in Nixpkgs. (or can this be done with flakes?)
- Start community-wide discussion if there should be a coordinated effort to support Disnix.
