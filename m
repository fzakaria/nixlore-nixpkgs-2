From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-pages: Make it findable by manpages
Date: Tue, 10 Nov 2020 18:19:22 +0000
Message-ID: <99051.c724879228@nixpkgs.nixlore.dev>
In-Reply-To: <99051@nixpkgs.nixlore.dev>
References: <99051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99051#issuecomment-724879228
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jeff-hykin This packages doesn't provide the `man` binary, it provides man pages for many C development things. This PR makes e.g. this work:
```
$ nix-shell -p manpages man less -I nixpkgs=$PWD --pure --run 'man puts'
```
