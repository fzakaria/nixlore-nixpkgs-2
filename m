From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.38-23 -> 2.38-27
Date: Mon, 22 Jan 2024 10:47:17 +0000
Message-ID: <258972.rc1461681644@nixpkgs.nixlore.dev>
In-Reply-To: <258972.rc1454962456@nixpkgs.nixlore.dev>
References: <258972@nixpkgs.nixlore.dev> <258972.rc1454962456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258972#discussion_r1461681644
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/2.38-master.patch.gz b/pkgs/development/libraries/glibc/2.38-master.patch.gz

I think we should have guidelines on this in nixpkgs, and at least while reviewing this PR, we didn't have, or none of the reviewers were aware of it, at least it wasn't mentioned in the review process.

Now that this already has been living in master, turning this into an uncompressed version now would increase the size even further, so not sure it's a sensible thing to do.

To prevent these things from further happening, I'd propose to:

 - make sure we document this as guidelines in nixpkgs' `CONTRIBUTING.md`
 - send an email to glibc folks about exposing tarballs for their bugfix releases
