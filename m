From: "Antiz96" <Antiz96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workbench: init at 43.3
Date: Mon, 27 Feb 2023 22:49:08 +0000
Message-ID: <208866.c1447231851@nixpkgs.nixlore.dev>
In-Reply-To: <208866@nixpkgs.nixlore.dev>
References: <208866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208866#issuecomment-1447231851
X-GitHub-Login: Antiz96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe the warning isn't visible enough? Perhaps I should exit with an error if not running in a sandbox.
> 
> WDYT?

Hi @sonnyp, I'm the one that rejected your [deletion request](https://lists.archlinux.org/archives/list/aur-requests@lists.archlinux.org/thread/GESX6KGEZI45VIDSUW4THJBYMYZ2VRPC/) for the `workbench-git` AUR package.  
  
If running `workbench` outside of a sandbox environment is a concern, I think you should indeed make a more detailed warning or eventually consider the exit/error if not running in a sandbox.
While we get the initial concern, `workbench` is a free software licensed under the GPL license. According to that, there's not much we can do to prevent people redistributing `workbench` as they please. We can only assume that people read the related warning on the upstream repo before installing `workbench` from the AUR.
