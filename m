From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: update guile to current version
Date: Fri, 13 Nov 2020 13:05:34 +0000
Message-ID: <103209.c726754029@nixpkgs.nixlore.dev>
In-Reply-To: <103209@nixpkgs.nixlore.dev>
References: <103209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103209#issuecomment-726754029
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 92 packages failed to build:
>    * automysqlbackup
> ...

Thanks! I'm not too familiar with nixpkgs-review so I might need some hand-holding here.

`nixpkgs-review pr -p automysqlbackup 103209` succeeds for me, now. Could that be because it was a transient error, or because `staging` moved since?
