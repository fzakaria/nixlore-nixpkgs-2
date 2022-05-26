From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go 1.17.5 on release-21.11 affected by CVE-2022-29526
Date: Thu, 26 May 2022 17:06:24 +0000
Message-ID: <174764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174764
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
> The syscall.Faccessat function checks whether the calling process can access a file. Faccessat contains a bug where it checks a file’s group permission bits if the process’s user is a member of the process’s group rather than a member of the file’s group.

### Additional context
- Fixed in 1.17.10 https://github.com/golang/go/commit/04781d14d2d33acbaf70f77e3a58ae0f3c90757c
- Debian Metadata https://security-tracker.debian.org/tracker/CVE-2022-29526

### Notify maintainers
@c00w 
@cstrahan
@Frostman 
@kalbasit 
@Mic92 
@orivej 
@rvolosatovs 
@zowoq

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174764
