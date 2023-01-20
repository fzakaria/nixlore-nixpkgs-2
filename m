From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlcs,mir: bump
Date: Fri, 20 Jan 2023 20:27:33 +0000
Message-ID: <211786.c1398894822@nixpkgs.nixlore.dev>
In-Reply-To: <211786@nixpkgs.nixlore.dev>
References: <211786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211786#issuecomment-1398894822
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
--   No package 'wayland-client' found
[...]
error: builder for '/nix/store/9malirv40qj7ni7gnngpz4sx1ygisvsv-wlcs-1.5.0.drv' failed with exit code 1;
```
I suppose `wlcs` should be marked Linux-only, oops. `wayland` on Darwin is just 3 text files (lol).
