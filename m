From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i2p: 1.6.1 -> 1.7.0
Date: Sat, 19 Mar 2022 15:57:07 +0000
Message-ID: <162958.c1073033996@nixpkgs.nixlore.dev>
In-Reply-To: <162958@nixpkgs.nixlore.dev>
References: <162958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162958#issuecomment-1073033996
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The download URL seems to be changed:
```
error: builder for '/nix/store/jqhgaxzglgdwcnsk9jf1b0bqfpi9a0xr-i2psource_1.7.0.tar.bz2.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://download.i2p2.de/releases/1.7.0/i2psource_1.7.0.tar.bz2
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (7) Failed to connect to download.i2p2.de port 443 after 508 ms: Connection refused
       > error: cannot download i2psource_1.7.0.tar.bz2 from any mirror
       For full logs, run 'nix log /nix/store/jqhgaxzglgdwcnsk9jf1b0bqfpi9a0xr-i2psource_1.7.0.tar.bz2.drv'.
```

On the official page, the direct download points to https://files.i2p-projekt.de/1.7.0/i2psource_1.7.0.tar.bz2
