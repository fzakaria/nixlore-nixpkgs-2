From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirakurun: use node 18
Date: Wed, 24 May 2023 18:43:49 +0000
Message-ID: <233092.rc1204623618@nixpkgs.nixlore.dev>
In-Reply-To: <233092.rc1199780813@nixpkgs.nixlore.dev>
References: <233092@nixpkgs.nixlore.dev> <233092.rc1199780813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233092#discussion_r1204623618
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mirakurun/mirakurun.1 b/pkgs/applications/video/mirakurun/mirakurun.1
> @@ -0,0 +1,44 @@
> +.Dd $Mdocdate$

As noted in this document, the primary way of using Mirakurun is through the NixOS module. So the main document is in the options section of the NixOS manual, and this man page isn't something that I meant to prominently feature in the manual.

Additionally, this is  mainly written for people who try to run the command directly and get confused. For that audience, it's not very clear at first that this is an Nix-provided command instead of something provided by upstream and I think it's natural to look in the man pages.
