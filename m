From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi fails to start due to libEGL glibc version mismatch
Date: Wed, 14 Apr 2021 06:56:45 +0000
Message-ID: <119329.c819278142@nixpkgs.nixlore.dev>
In-Reply-To: <119329@nixpkgs.nixlore.dev>
References: <119329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119329#issuecomment-819278142
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like you installed kodi from unstable on stable. libgl is impure even on nixos so you probably shouldn't mix versions like that.
