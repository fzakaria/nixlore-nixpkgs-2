From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cambalache: init at 0.8.0
Date: Sat, 11 Dec 2021 11:34:09 +0000
Message-ID: <138940.c991609553@nixpkgs.nixlore.dev>
In-Reply-To: <138940@nixpkgs.nixlore.dev>
References: <138940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138940#issuecomment-991609553
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Why python3.pkgs instead of python3Packages?

It is shorter. And these days, the latter is alias of the former.
 
> * Why unstableGitUpdater, nor stable?

I had to switch to git revision because 0.7.4 was broken. Now that 0.8.0 has been released, that probably will no longer be necessary.

> * And why is it still draft? I successfully built v0.8.0 (latest) with similar build file...

See the checkboxes in the OP.
