From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sasquatch: 4.4 -> 4.5.1-1
Date: Tue, 02 Jan 2024 20:42:41 +0000
Message-ID: <219169.c1874525335@nixpkgs.nixlore.dev>
In-Reply-To: <219169@nixpkgs.nixlore.dev>
References: <219169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219169#issuecomment-1874525335
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @vlaci, there seems to be a typo in the meta attribute of the package, please fix it, so that the ofborg evaluation test passes, see more details : https://gist.github.com/GrahamcOfBorg/6d11645476eaaef9b7fc87c573d4a188, `meta.mainprogram` should be `meta.mainProgram`. 

I cannot help further as I'm inexperienced in reviews @qkaiser, maybe mentioning the pull request as ready for review here, should bring this PR to more experienced reviewers : https://discourse.nixos.org/t/prs-ready-for-review and hopefully help.
