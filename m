From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Wed, 25 Jan 2023 13:40:33 +0000
Message-ID: <194634.c1403637893@nixpkgs.nixlore.dev>
In-Reply-To: <194634@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1403637893
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As most of the TODOs are either done or have been marked "follow up PR" (great job on keeping the list up-to-date, btw!) I'd say get the last 1-2 things done if they _really_ can't be done afterwards, run tests if necessary, and then land this - dealing with fallout afterwards directly on `master`. 

The upside to this is, that while contributing a fix for a specific issue to this large changeset is not very ergonomic for other users, fixing whatever they need in a PR themselves is very doable for downstream packages in nixpkgs. That is, once this lands on `master`, it can be worked on & progressed by other users as well again.

Edit: Of course CI needs to pass.
