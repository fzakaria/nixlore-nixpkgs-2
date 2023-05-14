From: "johnfanv2" <johnfanv2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.lenovo-legion: init at 2023-04-02-16-53-51
Date: Sun, 14 May 2023 13:46:54 +0000
Message-ID: <228506.c1546904460@nixpkgs.nixlore.dev>
In-Reply-To: <228506@nixpkgs.nixlore.dev>
References: <228506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228506#issuecomment-1546904460
X-GitHub-Login: johnfanv2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am the developer of the upstream project [https://github.com/johnfanv2/LenovoLegionLinux](https://github.com/johnfanv2/LenovoLegionLinux). I had some problems with pkexec and the .desktop file on Ubuntu, too. I made it work by creating a policy for pkexec, see https://github.com/johnfanv2/LenovoLegionLinux/blob/main/python/legion_linux/legion_linux/legion_gui.policy. 
But I am not sure if this is how its done in this distribution.
