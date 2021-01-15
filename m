From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam-fhsenv: don't unshare pid
Date: Fri, 15 Jan 2021 20:30:11 +0000
Message-ID: <109466.c761181679@nixpkgs.nixlore.dev>
In-Reply-To: <109466@nixpkgs.nixlore.dev>
References: <109466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109466#issuecomment-761181679
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make it work with `steam-run`, we also need to put the `unshareXXX` code into the `buildFhsUserEnv` created in the `passthru.run = buildFHSUserEnv`. Also, does it make sense to copy all the unshare stuff, like `unshare{User,Ipc,Pid,Net,Uts,CGroup}`?
