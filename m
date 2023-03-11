From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlalchemy_1: bring back 1.x for .databases
Date: Sat, 11 Mar 2023 16:21:47 +0000
Message-ID: <220680.c1464945828@nixpkgs.nixlore.dev>
In-Reply-To: <220680@nixpkgs.nixlore.dev>
References: <220680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220680#issuecomment-1464945828
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only `ormar` and `slack-sdk` indicate a conflict.

```
       > Found duplicated packages in closure for dependency 'SQLAlchemy':
       >   SQLAlchemy 1.4.46 (/nix/store/9bd7a5xrj8jb5q1b70qx5xahgidrdw36-python3.10-SQLAlchemy-1.4.46/lib/python3.10/site-packages)
       >   SQLAlchemy 2.0.4 (/nix/store/i8316ag8a8bqcqb14c9pj7a02wss56ak-python3.10-SQLAlchemy-2.0.4/lib/python3.10/site-packages)
       >
       > Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
       For full logs, run 'nix log /nix/store/pwxj0s7l4819drnzii9ysa2ppzaiib8v-python3.10-ormar-0.12.1.drv'.
```

```
       > Found duplicated packages in closure for dependency 'SQLAlchemy':
       >   SQLAlchemy 1.4.46 (/nix/store/9bd7a5xrj8jb5q1b70qx5xahgidrdw36-python3.10-SQLAlchemy-1.4.46/lib/python3.10/site-packages)
       >   SQLAlchemy 2.0.4 (/nix/store/i8316ag8a8bqcqb14c9pj7a02wss56ak-python3.10-SQLAlchemy-2.0.4/lib/python3.10/site-packages)
       >
       > Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
       For full logs, run 'nix log /nix/store/qadww9advysb7kzihwlmgm2hbf8niaph-python3.10-slack-sdk-3.20.1.drv'.
```
