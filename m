From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox: Unable to compile VirtualBox kernel modules with kernel 5.10
Date: Tue, 29 Dec 2020 18:22:05 +0000
Message-ID: <107648.c752193199@nixpkgs.nixlore.dev>
In-Reply-To: <107648@nixpkgs.nixlore.dev>
References: <107648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107648#issuecomment-752193199
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People, for me, running the latest version of Zen, the first patch was all I needed, graphics ok, shared folder ok. I tested a Windows 10 previously created and two Debian 10 (via vagrant) one already provisioned and another new.

Can anyone else test before sending a PR?

In the meantime I will look for the possibility of using an IF for kernel versions >= 5.10 and applying the patch only to them.

![virtualbox-510](https://user-images.githubusercontent.com/53131727/103305290-80150180-49e9-11eb-9195-49d29ce85b74.png)
