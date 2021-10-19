From: "j4m3s-s" <j4m3s-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: init at 13_beta
Date: Tue, 19 Oct 2021 07:41:55 +0000
Message-ID: <120352.c946447706@nixpkgs.nixlore.dev>
In-Reply-To: <120352@nixpkgs.nixlore.dev>
References: <120352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120352#issuecomment-946447706
X-GitHub-Login: j4m3s-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use this config and it has been working for a few months : 
```
users.users.openvpn = {
      isSystemUser = lib.mkForce true;
      description = "Openvpn user";
    };
users.users.openvpn.group = "openvpn";
users.groups.openvpn = {};
environment.systemPackages = [ myPkgs.openvpn3 ];
```
