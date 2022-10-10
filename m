From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Mon, 10 Oct 2022 17:00:01 +0000
Message-ID: <194634.c1273595025@nixpkgs.nixlore.dev>
In-Reply-To: <194634@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1273595025
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rrbutani Targeting staging is unfortunate since it'll make this PR take longer to hit master, but I think it might be the easiest thing for us to do. Besides, a week or so of wait time isn't the end of the world.

If you chose to retarget this PR to staging, also add a commit bumping `_latest`, since you might as well eat the rebuilds in that case :)
