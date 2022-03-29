From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipewire: error in systemd logs since pactl is missing
Date: Tue, 29 Mar 2022 09:29:47 +0000
Message-ID: <166215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166215
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Just saw this streaming by:
`Mar 29 01:40:49 porty pipewire-pulse[1247811]: pw.conf: execvp error 'pactl': No such file or directory`

Maybe there's a missing dep somewhere.

nixos-unstable: ce8cbe3c01fd8ee2de526ccd84bbf9b82397a510

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166215
