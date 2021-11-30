From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netdata: add configDir option
Date: Tue, 30 Nov 2021 12:06:25 +0000
Message-ID: <147248.c982573898@nixpkgs.nixlore.dev>
In-Reply-To: <147248@nixpkgs.nixlore.dev>
References: <147248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147248#issuecomment-982573898
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed add `pgrep` command to `PATH`:
```
/nix/store/7p35219vghilw3zp5v0zd2j1anyj5qyj-netdata-1.31.0/libexec/netdata/plugins.d/system-info.sh: line 373: pgrep: command not found
2021-11-30 14:55:53: netdata INFO  : MAIN : NETDATA_CONTAINER_OS_NAME=none
```
