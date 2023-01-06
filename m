From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-dotnet-module: avoid `/run/user` for downloading packages
Date: Fri, 06 Jan 2023 20:09:25 +0000
Message-ID: <209357.c1374075021@nixpkgs.nixlore.dev>
In-Reply-To: <209357@nixpkgs.nixlore.dev>
References: <209357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209357#issuecomment-1374075021
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does seem like a better choice based on the standard, but it's not used as much as /tmp in nixpkgs.  In fact, most of the references are stopping things from using it.  This seems like a pretty general question, and I'm not sure I'm the right person to answer it just because I worked on these packages recently.

There's some interesting discussion branching off from [this issue](https://github.com/NixOS/nixpkgs/issues/54707).
