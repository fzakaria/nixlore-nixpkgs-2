From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos test ref/04 better control test env symbols
Date: Tue, 17 Aug 2021 20:40:20 +0000
Message-ID: <125992.r732198300@nixpkgs.nixlore.dev>
In-Reply-To: <125992@nixpkgs.nixlore.dev>
References: <125992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125992#pullrequestreview-732198300
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This look pretty nice!

It seems there is currently a small issue:
```
./result/bin/nixos-test-driver --help
Traceback (most recent call last):
  File "/nix/store/ajbsh6jrsv7rv5bcjyjkg7pa79x0nba0-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 1033, in <module>
    arg_parser.add_argument(
  File "/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/lib/python3.9/argparse.py", line 1416, in add_argument
    action = action_class(**kwargs)
  File "/nix/store/ajbsh6jrsv7rv5bcjyjkg7pa79x0nba0-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 959, in __init__
    super(EnvDefault, self).__init__(
TypeError: __init__() got an unexpected keyword argument 'metavat'
```
Also, could you rebase it since required PRs have been merged?
