From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sub-batch: 0.4.0 -> 0.4.1
Date: Sat, 30 Oct 2021 19:25:25 +0000
Message-ID: <143843.c955580607@nixpkgs.nixlore.dev>
In-Reply-To: <143843@nixpkgs.nixlore.dev>
References: <143843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143843#issuecomment-955580607
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spurious failure? Not sure what this means:

```
installer options: --no-channel-add --darwin-use-unencrypted-nix-store-volume --nix-extra-conf-file /tmp/nix.conf --daemon --daemon-user-count 4
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100   220  100   220    0     0   1456      0 --:--:-- --:--:-- --:--:--  1456
/dev/fd/63: 2: Syntax error: newline unexpected
child_process.js:642
    throw err;
    ^
```

@ofborg eval
