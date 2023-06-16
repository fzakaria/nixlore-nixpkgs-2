From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: make many outputs that contain zip files reproducible
Date: Fri, 16 Jun 2023 11:39:34 +0000
Message-ID: <236976.r1483276586@nixpkgs.nixlore.dev>
In-Reply-To: <236976@nixpkgs.nixlore.dev>
References: <236976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236976#pullrequestreview-1483276586
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This works fine, but what I don't like is that it dramatically increases the build time. `strip-nondeterminism` took nearly 10 minutes to process the jar file. I'd have to disable that step during package development.

Reviewed-by: emmanuelrosa <emmanuelrosa@users.noreply.github.com>
