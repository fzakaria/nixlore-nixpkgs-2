From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: Cannot import `tkinter`
Date: Wed, 21 Jun 2023 13:46:30 +0000
Message-ID: <238990.c1600867457@nixpkgs.nixlore.dev>
In-Reply-To: <238990@nixpkgs.nixlore.dev>
References: <238990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238990#issuecomment-1600867457
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe https://github.com/NixOS/nixpkgs/pull/235268 is related.

I'm not sure: [tk-8_6_13-find-library.patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/tk/tk-8_6_13-find-library.patch) is pretty much the same as [different-prefix-with-tcl.patch](https://github.com/NixOS/nixpkgs/blob/a86e1f5dac8aac6629cacc9ccf99725d082e1f02/pkgs/development/libraries/tk/different-prefix-with-tcl.patch), which was accidentally dropped on the last Tk upgrade. (And the commit is on 23.05, too.)
