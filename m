From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm*: Fix core usage & remove progress bar in tests
Date: Sat, 03 Sep 2022 19:18:24 +0000
Message-ID: <188540.r1095551909@nixpkgs.nixlore.dev>
In-Reply-To: <188540@nixpkgs.nixlore.dev>
References: <188540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188540#pullrequestreview-1095551909
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Regarding `--no-progress-bar`: My bad, this does alter the output behaviour on Linux then but IMO it's still fine and likely even still desirable (the disadvantage is that watching the build output doesn't indicate the progress anymore but that information is only relevant when watching builds and AFAIK such output is often disabled in other places in Nixpkgs).

Anyway, LGTM now, thanks :)

Reviewed-by: primeos <primeos@users.noreply.github.com>
