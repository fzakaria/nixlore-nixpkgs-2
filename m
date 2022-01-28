From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/test-driver: non-destructively check for open ports
Date: Fri, 28 Jan 2022 21:32:25 +0000
Message-ID: <157195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157195
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, we use `nc -z` to check for open ports. This works, but it also connects to the port which can have an effect. Maybe it would be better to use `lsof -i:$PORT` or `netstat` to do this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157195
