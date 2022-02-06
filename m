From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-unstable` `linux-pam` broken
Date: Sun, 06 Feb 2022 05:14:12 +0000
Message-ID: <158322.c1030753999@nixpkgs.nixlore.dev>
In-Reply-To: <158322@nixpkgs.nixlore.dev>
References: <158322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158322#issuecomment-1030753999
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please correct me if I'm wrong, but it seems like your configuration is mixing the modules from 21.11 with the packages from unstable, so the pam module from 21.11 won't find `unix_chkpwd.orig` in the linux-pam package from unstable.
