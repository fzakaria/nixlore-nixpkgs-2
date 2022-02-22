From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinta: re-added missing runtime icons
Date: Tue, 22 Feb 2022 14:30:00 +0000
Message-ID: <161380.c1047854523@nixpkgs.nixlore.dev>
In-Reply-To: <161380@nixpkgs.nixlore.dev>
References: <161380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161380#issuecomment-1047854523
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/nghsjqf5fja0qsrq1ikbyjf6nac88q59-Pinta-2.0.2.drv' failed with exit code 1;
       > cp: target '/nix/store/x2c2cdczl0kj3rnni4i4870d5rzivrh5-Pinta-2.0.2/share/icons/hicolor/16x16/' is not a directory
```

Adding `mkdir -p $out/share/icons/hicolor/16x16/` however fixes both the build and the issue.
