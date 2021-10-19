From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Tue, 19 Oct 2021 20:26:53 +0000
Message-ID: <100057.c947079107@nixpkgs.nixlore.dev>
In-Reply-To: <100057@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#issuecomment-947079107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

klauncher does not have ``__NIXOS_SET_ENVIRONMENT_DONE`` set for me on wayland.

----

Well, that is not working for bash.

```
- The option definition `programs.bash.enable' in `/etc/nixos/configuration.nix' no longer has any effect; please remove it.
```
