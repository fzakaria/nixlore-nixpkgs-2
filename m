From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme nixos test failure in apache httpd test cases
Date: Mon, 15 Mar 2021 10:33:38 +0000
Message-ID: <114751.c799309366@nixpkgs.nixlore.dev>
In-Reply-To: <114751@nixpkgs.nixlore.dev>
References: <114751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114751#issuecomment-799309366
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Change the UMask to 0022 (currently 0023) so that any group can read the folder.

That seems to align with the purpose of the challenge directory. If you change the umask, make sure it doesn't affect other files and directories.
