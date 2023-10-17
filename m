From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-23.05 iteration 9 - 2023-10-10
Date: Tue, 17 Oct 2023 11:35:44 +0000
Message-ID: <260159.c1766231424@nixpkgs.nixlore.dev>
In-Reply-To: <260159@nixpkgs.nixlore.dev>
References: <260159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260159#issuecomment-1766231424
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's really weird.  I see no change in `libcurl.pc` (except hashes and versions of dependencies).  It would also be surprising, given the curl diff on nix level, only 87ef095bdd15612e839c03b5de0332b7636807a5

I wonder if it's another instance of /nix/store hashes matching a hacky regex, or something similar.
