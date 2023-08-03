From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] systemd: 253.5 -> 254.3
Date: Thu, 03 Aug 2023 22:48:12 +0000
Message-ID: <243242.c1664732857@nixpkgs.nixlore.dev>
In-Reply-To: <243242@nixpkgs.nixlore.dev>
References: <243242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243242#issuecomment-1664732857
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo I'm seeing osqueryd issues with systemd v254:
```
août 04 00:47:07 core01 osqueryd[973941]: osqueryd started [version=5.5.1]
août 04 00:47:07 core01 osqueryd[973943]: E0804 00:47:07.948038 973943 init.cpp:700] An error occurred during extension manager startup: Extension socket directory missing: /var/osquery/osquery.em
août 04 00:47:07 core01 osqueryd[973943]: E0804 00:47:07.949370 973943 shutdown.cpp:79] Cannot activate filesystem logger plugin: Could not create file: /var/log/osquery/osqueryd.results.log
août 04 00:47:07 core01 osqueryd[973943]: Cannot activate filesystem logger plugin: Could not create file: /var/log/osquery/osqueryd.results.log
août 04 00:47:10 core01 osqueryd[973941]: E0804 00:47:10.672145 973942 shutdown.cpp:79] Worker returned exit status
août 04 00:47:10 core01 osqueryd[973941]: Worker returned exit status
août 04 00:47:10 core01 systemd[1]: osqueryd.service: Main process exited, code=exited, status=78/CONFIG
```

Please take a look if possible.
