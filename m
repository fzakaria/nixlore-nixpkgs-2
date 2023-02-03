From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iosevka: fix Darwin build
Date: Fri, 03 Feb 2023 13:19:05 +0000
Message-ID: <214344.c1415861530@nixpkgs.nixlore.dev>
In-Reply-To: <214344@nixpkgs.nixlore.dev>
References: <214344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214344#issuecomment-1415861530
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a (network?) error on x86_64-linux:

```
trying https://nodejs.org/dist/v18.14.0/node-v18.14.0.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
 18 39.5M   18 7496k    0     0  64584      0  0:10:41  0:01:58  0:08:43 85388
curl: (92) HTTP/2 stream 0 was not closed cleanly: INTERNAL_ERROR (err 2)
error: cannot download node-v18.14.0.tar.xz from any mirror
error: builder for '/nix/store/65vfq3q9abawhq1q59ay4asg7v1kipq2-node-v18.14.0.tar.xz.drv' failed with exit code 1;
```
