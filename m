From: "berberman" <berberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fcitx5-mozc: init at 2.26.4220.102
Date: Tue, 19 Jan 2021 08:53:17 +0000
Message-ID: <109735.c762696881@nixpkgs.nixlore.dev>
In-Reply-To: <109735@nixpkgs.nixlore.dev>
References: <109735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109735#issuecomment-762696881
X-GitHub-Login: berberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just tried linking the new version abseil-cpp, instead of fetching and compiling it in place. But it brokes.
> 
> Full build log:

Although not sure if it was the right way, dynamic linking abseil-cpp solved this.
