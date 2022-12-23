From: "timsueberkrueb" <timsueberkrueb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: don't fail if tmp dir exists
Date: Fri, 23 Dec 2022 15:12:19 +0000
Message-ID: <207345.c1364031402@nixpkgs.nixlore.dev>
In-Reply-To: <207345@nixpkgs.nixlore.dev>
References: <207345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207345#issuecomment-1364031402
X-GitHub-Login: timsueberkrueb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The manual provides the following example of an acceptable commit message: "zfs: Keep trying root import until it works" where the addressee is clearly `zfs` and not the committer/commit.

> (pkg-name | nixos/<module>): (from -> to | init at version | refactor | etc)
>
> (Motivation for change. Link to release notes. Additional information.)

The guidelines and the manual do not clearly specify how the commit message should be phrased. Instead, there are just some examples of acceptable commit messages. They all have in common that they are imperative sentences but in some the addressee is the committer/commit while in others it is the program/package.

Hence, I think that this commit message fulfills the guidelines.
