From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam browser protocol always opens a new copy of steam
Date: Sun, 14 Mar 2021 23:59:52 +0000
Message-ID: <116125.c799006027@nixpkgs.nixlore.dev>
In-Reply-To: <116125@nixpkgs.nixlore.dev>
References: <116125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116125#issuecomment-799006027
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note, you will also have to backport my changes to buildFHSUserEnv, which allows for `unsharePid` to be exposed
