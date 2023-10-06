From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/options: mkPackageOption: document better, add pkgsText and usePname options, refactor
Date: Fri, 06 Oct 2023 12:03:25 +0000
Message-ID: <258866.c1750525269@nixpkgs.nixlore.dev>
In-Reply-To: <258866@nixpkgs.nixlore.dev>
References: <258866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258866#issuecomment-1750525269
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil
I have split the PR into seven commits, and added tests for each change.
I believe the `pkgsText` parameter is necessary if the function is to work as originally advertised. I have removed mentions of the functionality that would require it from the commits before the parameter is added, though.
About `usePname`, feel free to reject if you don’t see it being useful. It was just an idea.
