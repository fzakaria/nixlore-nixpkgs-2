From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: Add routes from interfaces to [Route] section of .network file
Date: Fri, 21 Jan 2022 14:47:59 +0000
Message-ID: <144590.c1018574988@nixpkgs.nixlore.dev>
In-Reply-To: <144590@nixpkgs.nixlore.dev>
References: <144590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144590#issuecomment-1018574988
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you open a PR so we can run the tests?

Applying your patch as-is gives

```
error: A definition for option `systemd.network.networks.40-eth1.routes' is not of type `list of submodules'. Definition values:
       - In `/home/n/git/nixpkgs/nixos/modules/tasks/network-interfaces-systemd.nix':
           {
             routeConfig = {
               Gateway = [
                 "192.168.1.1"
               ];
           ...
```
