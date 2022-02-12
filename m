From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elementary-planner: 2.7 -> 3.0.5
Date: Sat, 12 Feb 2022 01:33:38 +0000
Message-ID: <159249.c1036920857@nixpkgs.nixlore.dev>
In-Reply-To: <159249@nixpkgs.nixlore.dev>
References: <159249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159249#issuecomment-1036920857
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the PR description to hide the test instructions. Exising elementary-planner 2 users should **NOT** test or even try to launch 3.0.2 as it will drop all your existing data without warning as reported in:

- https://github.com/alainm23/planner/issues/849
- https://github.com/alainm23/planner/issues/852
