From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inconsistent information about services.nginx.stateDir in 20.09 release notes
Date: Sat, 31 Oct 2020 07:35:52 +0000
Message-ID: <102211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102211
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

20.09 release notes say:

"Nginx web server now starting with additional sandbox/hardening options. **By default, write access to services.nginx.stateDir is allowed**."

But then later on say that the option has been removed:

"The Nginx log directory has been moved to /var/log/nginx, the cache directory to /var/cache/nginx. **The option services.nginx.stateDir has been removed.** "

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102211
