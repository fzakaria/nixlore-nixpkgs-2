From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boinc crashes on startup,too many levels of symbolic links
Date: Thu, 02 Sep 2021 00:44:36 +0000
Message-ID: <122685.c910962145@nixpkgs.nixlore.dev>
In-Reply-To: <122685@nixpkgs.nixlore.dev>
References: <122685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122685#issuecomment-910962145
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.kernel.org/doc/html/latest/filesystems/autofs.html#autofs-name-spaces-and-shared-mounts

This is the solution, only problem now is I can't figure how how to get the mount to have shared option with systemd mount unit / NixOS configuration.
