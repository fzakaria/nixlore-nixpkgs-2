From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxos/qemu-vm: add option to share test dirs
Date: Wed, 22 Dec 2021 12:32:33 +0000
Message-ID: <151725.c999543411@nixpkgs.nixlore.dev>
In-Reply-To: <151725@nixpkgs.nixlore.dev>
References: <151725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151725#issuecomment-999543411
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is becoming a mess. The module needs to be split up into one that is just about creating images and another about `nixosTest` VMs. The specifics of those VM tests shouldn't matter. Those should just be a consumer of the image building module.

#148186 seems to do something like this, but does not "rebase" the testing infrastructure on top of it. Perhaps you could work together?
