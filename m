From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netplan: 0.105 -> 0.106
Date: Wed, 24 May 2023 12:53:40 +0000
Message-ID: <216558.c1561091690@nixpkgs.nixlore.dev>
In-Reply-To: <216558@nixpkgs.nixlore.dev>
References: <216558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216558#issuecomment-1561091690
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Traceback (most recent call last):
  File "/nix/store/88yk9vgqfhc2ikg5imav2wb68l9cdiv3-netplan-0.106/bin/netplan", line 23, in <module>
    netplan.main()
  File "/nix/store/88yk9vgqfhc2ikg5imav2wb68l9cdiv3-netplan-0.106/share/netplan/netplan/cli/core.py", line 42, in main
    self.parse_args()
  File "/nix/store/88yk9vgqfhc2ikg5imav2wb68l9cdiv3-netplan-0.106/share/netplan/netplan/cli/core.py", line 35, in parse_args
    import netplan.cli.commands
  File "/nix/store/88yk9vgqfhc2ikg5imav2wb68l9cdiv3-netplan-0.106/share/netplan/netplan/cli/commands/__init__.py", line 27, in <module>
    from netplan.cli.commands.status import NetplanStatus
  File "/nix/store/88yk9vgqfhc2ikg5imav2wb68l9cdiv3-netplan-0.106/share/netplan/netplan/cli/commands/status.py", line 28, in <module>
    import dbus
ModuleNotFoundError: No module named 'dbus'
```
