From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fix `pytorchWithCuda`, fix `cupy`, upgrade `cudnn`
Date: Sun, 03 Apr 2022 03:40:33 +0000
Message-ID: <166784.r929622632@nixpkgs.nixlore.dev>
In-Reply-To: <166784@nixpkgs.nixlore.dev>
References: <166784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166784#pullrequestreview-929622632
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Overall, I feel OK merging this now and immediately following up with a clean-up PR that would adjust the cudnn and cudatoolkit attributes so as to minimize the total number of ad hoc parameters passed to `callPackage`s: the first step makes the attributes of nixpkgs buildable, the second fixes the overlays UX, which seems like a reasonable allocation of priorities

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
