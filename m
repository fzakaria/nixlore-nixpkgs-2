From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-fhs-userenv: fixes for mount points
Date: Tue, 26 Jan 2021 15:10:57 +0000
Message-ID: <110825.c767608462@nixpkgs.nixlore.dev>
In-Reply-To: <110825@nixpkgs.nixlore.dev>
References: <110825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110825#issuecomment-767608462
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Links in `rambox-pro` still doesn't work for me, but this may be related to #108995 since I use `release-20.09`.

My only issue with this PR is that it affects everything that uses `buildFHSUserEnv`, so the implications are probably bigger than I have as context.

Maybe @Atemu or @abbradar can help reviewing here :thinking: ?
