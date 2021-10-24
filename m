From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dunst: 1.6.1 -> 1.7.0
Date: Sun, 24 Oct 2021 14:09:33 +0000
Message-ID: <142716.r787517077@nixpkgs.nixlore.dev>
In-Reply-To: <142716@nixpkgs.nixlore.dev>
References: <142716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142716#pullrequestreview-787517077
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

From the release message:
> Previously the readme said dunst depended on GTK3, which hasn't been the case
for a while. Make sure that GTK3 is not included as a dependency.

There are also some changes to where `SYSCONFDIR` is set, we might want it to use the new XDG compliant location, please read more about it in the release message here: https://github.com/dunst-project/dunst/releases/tag/v1.7.0
