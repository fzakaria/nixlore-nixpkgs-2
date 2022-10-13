From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: use upstream make install
Date: Thu, 13 Oct 2022 16:19:04 +0000
Message-ID: <195744.c1277871613@nixpkgs.nixlore.dev>
In-Reply-To: <195744@nixpkgs.nixlore.dev>
References: <195744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195744#issuecomment-1277871613
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you run them individually with nix run on the PR branch does it work? Think it's something to do with having both in the same env with the different QT versions.

```
error: builder for '/nix/store/n1cg9zx2acv6w784xfd4jik8yx8qm77b-review-shell.drv' failed with exit code 1;
       last 3 log lines:
       > Error: detected mismatched Qt dependencies:
       >     /nix/store/rzh41hv0w6vglydmx36ad22kqdd6fska-qtbase-6.4.0-dev
       >     /nix/store/nlviw38mbi7hjwgxxs0nv844qpak78b1-qtbase-5.15.6-dev
       For full logs, run 'nix log /nix/store/n1cg9zx2acv6w784xfd4jik8yx8qm77b-review-shell.drv'.

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/195744

2 packages built:
qutebrowser qutebrowser-qt6
```

^ it's failing after successfully building both
