From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: k3s: wrap k3s with slirp4netns ?
Date: Mon, 09 Oct 2023 09:34:08 +0000
Message-ID: <259954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259954
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

This is my first try with k3s and I hit:
```
❯ k3s server --rootless
WARN[0000] Cannot set cgroup2 evacuation, make sure to run k3s as a systemd unit 
FATA[0000] exec: "slirp4netns": executable file not found in $PATH 
```
I will try the module but it doesn't seem to wrap it either.

This is on unstable

cc @euank @yajo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259954
