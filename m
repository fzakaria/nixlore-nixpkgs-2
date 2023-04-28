From: "gelerum" <gelerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Timeshift can't find the .../script.sh to create a snapshot
Date: Fri, 28 Apr 2023 13:11:41 +0000
Message-ID: <228728.c1527544112@nixpkgs.nixlore.dev>
In-Reply-To: <228728@nixpkgs.nixlore.dev>
References: <228728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228728#issuecomment-1527544112
X-GitHub-Login: gelerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah I believe only btrfs option works right now, for rsync mode **lots** of things needs to be fixed (either on upstream or by patching).
> 
> For example, for the script it executes, I guess the shebang won't work since we [don't have /bin/bash](https://github.com/linuxmint/timeshift/blob/94315c5463b2331f5e506caa4d495d07b76a8bca/src/Utility/TeeJee.Process.vala#LL89C1-L89C1) upside_down_face

Any good replacement which works good on NixOS
