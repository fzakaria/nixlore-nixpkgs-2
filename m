From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules/flake/source-info: new module
Date: Sat, 16 Jul 2022 10:39:11 +0000
Message-ID: <179772.c1186148349@nixpkgs.nixlore.dev>
In-Reply-To: <179772@nixpkgs.nixlore.dev>
References: <179772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179772#issuecomment-1186148349
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Implementation lgtm. I think we'll need to create a section in the NixOS manual as well.  There currently isn't one, but that's going to be a problem when flakes are released.  If we're going to write those docs last minute, they'll be incomplete, and probably skip over this feature.

I just checked that the missing docs were not only flakes for NixOS but also flakes for Nix. But, unfortunately, writing a whole bunch of such docs is out of my reach right now.  Hence I added a section for this feature but did not integrate it into the current NixOS manual. This way, someone will notice that it is there in the future.
