From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Sun, 06 Mar 2022 13:33:42 +0000
Message-ID: <162063.c1059963794@nixpkgs.nixlore.dev>
In-Reply-To: <162063@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#issuecomment-1059963794
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If use `nixops` error check` logrotate.conf`. The `nginx service` is not installed on this server.
```
error: /tmp/logrotate.conf:36 unknown user 'nginx'
error: found error in "/var/log/nginx/access.log"
error: builder for '/nix/store/byp1s9wd1k1gmd8hyklz03s6a9aram99-logrotate.conf.drv' failed with exit code 1;
       last 2 log lines:
       > error: /tmp/logrotate.conf:36 unknown user 'nginx'
       > error: found error in "/var/log/nginx/access.log"
       For full logs, run 'nix log /nix/store/byp1s9wd1k1gmd8hyklz03s6a9aram99-logrotate.conf.drv'.

```
