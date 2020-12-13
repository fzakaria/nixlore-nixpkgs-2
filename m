From: "neonfuz" <neonfuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qusb2snes: init at 0.7.19.1
Date: Sun, 13 Dec 2020 20:18:26 +0000
Message-ID: <106836.c744062512@nixpkgs.nixlore.dev>
In-Reply-To: <106836@nixpkgs.nixlore.dev>
References: <106836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106836#issuecomment-744062512
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a quick look at the changes, it all looks good but I suggest using fetchFromGitHub over fetchTarball when fetching from github, idr why but it's preferred (something like faster downloads).
