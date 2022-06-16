From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Thu, 16 Jun 2022 23:16:47 +0000
Message-ID: <175919.c1158253160@nixpkgs.nixlore.dev>
In-Reply-To: <175919@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#issuecomment-1158253160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, ofborg still fails. Going to check in the next few days, why exactly. Misinterpreted the error last time, looking at [logs.nix.ci/?key=nixos/nixpkgs.175919&attempt_id=b70e7150-e264-45fa-bee5-0f132589b469](https://logs.nix.ci/?key=nixos/nixpkgs.175919&attempt_id=b70e7150-e264-45fa-bee5-0f132589b469) it seems like some device attestation related stuff or so breaks in the ci. The test passes locally for me shrug
> 
> EDIT: probably related to #176916 which ofborg already has, but don't locally.

Yeah, thats the log I posted earlier.

> (I've left the branch dirty for the moment, because I am not sure if you can easily review just the most recent changes if I squash and force-push. Will rebase on master & squash before eventual merge).

If you don't force push excessively GitHub can diff force pushes.

> And a full-blown selenium-based test could be a good project for another PR.

The tests should mostly prevent easy breakages while updating dependencies. In the end if no one is using the software it can break over time.
