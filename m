From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canon-cups-ufr2: deprecate phases
Date: Mon, 16 Aug 2021 10:34:59 +0000
Message-ID: <133514.r730562365@nixpkgs.nixlore.dev>
In-Reply-To: <133514@nixpkgs.nixlore.dev>
References: <133514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133514#pullrequestreview-730562365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need to mark this broken

```
building '/nix/store/8dmik21m65c6p5kc09a8y3122lx34bg9-linux-UFRII-drv-v370-uken-05.tar.gz.drv'...

trying http://gdlp01.c-wss.com/gds/8/0100007658/08/linux-UFRII-drv-v370-uken-05.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0    10    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download linux-UFRII-drv-v370-uken-05.tar.gz from any mirr
```
