From: "rmst" <rmst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xrdp configuration cannot easily get access to xsession start scripts
Date: Sat, 06 Jan 2024 15:20:18 +0000
Message-ID: <126265.c1879726852@nixpkgs.nixlore.dev>
In-Reply-To: <126265@nixpkgs.nixlore.dev>
References: <126265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126265#issuecomment-1879726852
X-GitHub-Login: rmst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar that failed when I first tried but your comment led to me trying again and I managed to make it work, thanks! The issue was with auto login and the resulting keyring problems. Needed to set the keyring password to be empty to make it work. Same bug: https://bugs.launchpad.net/ubuntu/+source/meta-gnome3/+bug/2000063
