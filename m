From: "Katherine1" <Katherine1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos 22.05 GUI installer's manual partition creation is ... broken
Date: Thu, 13 Jul 2023 21:22:30 +0000
Message-ID: <175608.c1634939754@nixpkgs.nixlore.dev>
In-Reply-To: <175608@nixpkgs.nixlore.dev>
References: <175608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175608#issuecomment-1634939754
X-GitHub-Login: Katherine1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update based on 23.05:

It appears this is still an issue, and it is not tied to LUKS. I have found that attempting to use the manual partition option to create an LVM partition and then set up a Volume Group on it causes a crash regardless of if the LVM partition is encrypted or not.
