From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkinstall: mark as insecure
Date: Tue, 02 Feb 2021 19:39:36 +0000
Message-ID: <111672.c771923049@nixpkgs.nixlore.dev>
In-Reply-To: <111672@nixpkgs.nixlore.dev>
References: <111672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111672#issuecomment-771923049
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package seems very dead. Maybe we can remove it entirely?

`releaseTools.debBuild` depends on `checkinstall` and `vmTools` mentions it. I'm not sure what to do about those.
cc @abbradar @ztzg @aszlig
