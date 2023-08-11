From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itch: 25.6.2 -> 26.1.2
Date: Fri, 11 Aug 2023 15:49:16 +0000
Message-ID: <248321.c1675000516@nixpkgs.nixlore.dev>
In-Reply-To: <248321@nixpkgs.nixlore.dev>
References: <248321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248321#issuecomment-1675000516
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to build it but `itch-setup` fails with the followig error:

```warning: binary cache 'http://127.0.0.1:12304' is for Nix stores with prefix 'Nix::Store::getStoreDir', not '/nix/store'
error: builder for '/nix/store/1f6r4kk0zpv1p1xj7ps7z63hrwvk7i23-source.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://broth.itch.ovh/kkitch/linux-amd64/26.1.2/archive/default#.zip
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0    37    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
       For full logs, run 'nix log /nix/store/1f6r4kk0zpv1p1xj7ps7z63hrwvk7i23-source.drv'.
error: 1 dependencies of derivation '/nix/store/xngr2cvq7x6k24gb3mblap1007rxzczb-kitch-26.1.2.drv' failed to build
```
