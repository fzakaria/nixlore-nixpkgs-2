From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] realmd: init
Date: Sun, 26 Nov 2023 02:38:58 +0000
Message-ID: <181145.c1826472136@nixpkgs.nixlore.dev>
In-Reply-To: <181145@nixpkgs.nixlore.dev>
References: <181145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181145#issuecomment-1826472136
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately the `realm join` command fails with `/usr/bin/authselect` tool not found (which is a Redhat-only tool).
> 
> ```
> machine # [   13.565952] realmd[769]:  * /nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/bash -c /usr/bin/authselect select sssd with-mkhomedir --force && /nix/store/vapnrxrw3b21c7ji61bmnbzl2cj1vl96-systemd-254.3/bin/systemctl enable oddjobd.service && /nix/store/vapnrxrw3b21c7ji61bmnbzl2cj1vl96-systemd-254.3/bin/systemctl start oddjobd.service
> machine # [   13.573824] realmd[769]: process started: 934
> machine # [   13.580805] realmd[769]: /nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/bash: line 1: /usr/bin/authselect: No such file or directory
> ```
> 
> I think we need to adapt the realmd-distro.conf configuration file for NixOS.

Yes, working on this exactly right now. Will onboard the other suggestions too (including the INI config one)
