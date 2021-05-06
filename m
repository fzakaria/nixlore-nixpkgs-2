From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/_6tunnel: init
Date: Thu, 06 May 2021 12:01:41 +0000
Message-ID: <121895.c833467288@nixpkgs.nixlore.dev>
In-Reply-To: <121895@nixpkgs.nixlore.dev>
References: <121895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121895#issuecomment-833467288
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Short note: after setting `ProtectProc = true;` it throws this error now when starting:
```
Mai 06 13:58:00 thor systemd[1]: /nix/store/9rz6s8zplfvwfd2hzkwqcasrdlviv800-unit-6tunnel-5001.service/6tunnel-5001.service:32: Failed to parse /proc/ protection mode, ignoring: true
```
But I think we can ignore this, as it works fine.
