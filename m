From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: download from mercurial repository to GitHub
Date: Mon, 09 Nov 2020 08:07:41 +0000
Message-ID: <102418.c723841620@nixpkgs.nixlore.dev>
In-Reply-To: <102418@nixpkgs.nixlore.dev>
References: <102418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102418#issuecomment-723841620
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, but you should probably migrate the other openjdk versions (8, 12, 13, 14) as well.  And then change the target branch to staging because that causes a lot of rebuilds.
