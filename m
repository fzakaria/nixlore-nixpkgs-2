From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission: download directory creation on zfs filesystems prevents zfs from mounting
Date: Fri, 09 Oct 2020 19:36:47 +0000
Message-ID: <100074.c706367442@nixpkgs.nixlore.dev>
In-Reply-To: <100074@nixpkgs.nixlore.dev>
References: <100074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100074#issuecomment-706367442
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whatever the default is, I think, which is `transmission`. Perhaps also of note is that I'm running the transmission daemon, not the GUI things.

For now I worked around it by setting `services.transmission.downloadDirPermissions = "9999";`, which makes the directory creation to fail.
