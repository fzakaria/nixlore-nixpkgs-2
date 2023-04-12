From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: 19_beta -> 20
Date: Wed, 12 Apr 2023 17:17:49 +0000
Message-ID: <225875.c1505640405@nixpkgs.nixlore.dev>
In-Reply-To: <225875@nixpkgs.nixlore.dev>
References: <225875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225875#issuecomment-1505640405
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works well for me, useing as overlay right now. it also fixes dbus service, which was broken in 19_beta

```
-- Boot 7b425aa38e5b4cecaeec1a62620fbeb1 --
Mar 23 04:33:24 t440s systemd[1]: Started dbus-:1.3-net.openvpn.v3.log@0.service.
Mar 23 04:33:24 t440s openvpn3-service-logger[167547]: /nix/store/q2bdfqxcra3a7kzfvnc533xydyh2zvc9-openvpn3-19_beta/libexec/openvpn3-linux/openvpn3-service-logger: unrecognized option '--journald'
Mar 23 04:33:24 t440s systemd[1]: dbus-:1.3-net.openvpn.v3.log@0.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Mar 23 04:33:24 t440s systemd[1]: dbus-:1.3-net.openvpn.v3.log@0.service: Failed with result 'exit-code'.
```
