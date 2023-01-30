From: "boozedog" <boozedog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow local in virtualisation.docker.logDriver?
Date: Mon, 30 Jan 2023 15:58:36 +0000
Message-ID: <213603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213603
X-GitHub-Login: boozedog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`virtualisation.docker.logDriver` allows one of `"none", "json-file", "syslog", "journald", "gelf", "fluentd", "awslogs", "splunk", "etwlogs", "gcplogs"`

Any reason not to allow / use `local` as described below?

https://docs.docker.com/config/containers/logging/local/

@offlinehacker  @tailhook  @vdemeester  @periklis  @mikroskeem  @maxeaubrey 

https://discourse.nixos.org/t/allow-local-in-virtualisation-docker-logdriver/24884

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213603
