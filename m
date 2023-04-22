From: "watkinsr" <watkinsr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Sat, 22 Apr 2023 11:40:29 +0000
Message-ID: <153072.c1518621906@nixpkgs.nixlore.dev>
In-Reply-To: <153072@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#issuecomment-1518621906
X-GitHub-Login: watkinsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the server but got: 
```
[nix-shell:~/.cache/nixpkgs-review/pr-153072-12]$ nxserver
awk: fatal: cannot open file `/nix/store/7m6bhzh37cq1z4pml4a820f6lwbnplmw-nomachine-7.10.1/NX/scripts.static/etc/server/localhost/server.cfg' for reading: No such file or directory
Cannot found ServerRoot in /nix/store/7m6bhzh37cq1z4pml4a820f6lwbnplmw-nomachine-7.10.1/NX/scripts.static/etc/server/localhost/server.cfg configuration file
```

Any ideas?
