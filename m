From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] clamav: 0.105.1 -> 1.0.0
Date: Thu, 01 Dec 2022 11:11:59 +0000
Message-ID: <203656.r1200799012@nixpkgs.nixlore.dev>
In-Reply-To: <203656@nixpkgs.nixlore.dev>
References: <203656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203656#pullrequestreview-1200799012
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
$ /nix/store/rq90mjhj2vb1j4c9jkmfjzagp5lxchlj-clamav-1.0.0/bin/clamscan .
LibClamAV Error: cl_load(): No such file or directory: /nix/store/rq90mjhj2vb1j4c9jkmfjzagp5lxchlj-clamav-1.0.0/share/clamav
ERROR: Can't get file status
[...FAILED...]
```

Let's get this fixed in master first.
