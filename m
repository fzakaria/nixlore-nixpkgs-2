From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sylpheed: Use SNI; fixes TLSv1.3 to imap.gmail.com
Date: Tue, 15 Jun 2021 09:11:21 +0000
Message-ID: <126915.c861330388@nixpkgs.nixlore.dev>
In-Reply-To: <126915@nixpkgs.nixlore.dev>
References: <126915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126915#issuecomment-861330388
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126915` at b55b8b87 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- mail-notification
- sylpheed

--------

Result of `nixpkgs-review pr 126915` at b55b8b87 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- mail-notification
- sylpheed

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/mailreaders/sylpheed/default.nix:43:5:
```
   |
43 |     license = licenses.gpl2;
   |     ^
```
