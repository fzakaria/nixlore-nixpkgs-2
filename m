From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhhyou.lv2: init at unstable-2020-07-31
Date: Sat, 06 Jun 2020 15:48:09 +0000
Message-ID: <89171.c640080546@nixpkgs.nixlore.dev>
In-Reply-To: <89171@nixpkgs.nixlore.dev>
References: <89171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89171#issuecomment-640080546
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar All done.
It still needs:
```nix
 makeFlags = [ "DESTDIR=$(out)" "PREFIX=" ];
```
If you know how to have the makefile  "just work"™ on NixOS, please let us know at https://github.com/ryukau/LV2Plugins/issues/11

Thanks!
