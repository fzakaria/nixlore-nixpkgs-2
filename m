From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.eventlet: 0.26.1 -> 0.28.0
Date: Wed, 30 Sep 2020 15:50:26 +0000
Message-ID: <99157.r499576233@nixpkgs.nixlore.dev>
In-Reply-To: <99157@nixpkgs.nixlore.dev>
References: <99157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99157#pullrequestreview-499576233
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/99157
3 packages marked as broken and skipped:
python27Packages.zake python37Packages.zake python38Packages.zake

4 packages failed to build:
patroni python27Packages.cassandra-driver python37Packages.cassandra-driver python38Packages.cassandra-driver

16 packages built:
appdaemon gdbgui python27Packages.aioeventlet python27Packages.eventlet python27Packages.kazoo python37Packages.eventlet python37Packages.flask-socketio python37Packages.kazoo python37Packages.python-engineio python37Packages.python-socketio python38Packages.eventlet python38Packages.flask-socketio python38Packages.kazoo python38Packages.python-engineio python38Packages.python-socketio zk-shell
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
