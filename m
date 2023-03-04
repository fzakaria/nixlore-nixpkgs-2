From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: wayland support
Date: Sat, 04 Mar 2023 12:09:41 +0000
Message-ID: <219242.c1454718779@nixpkgs.nixlore.dev>
In-Reply-To: <219242@nixpkgs.nixlore.dev>
References: <219242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219242#issuecomment-1454718779
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the change:
```
$ nix path-info -Sh ./result
/nix/store/axi79fd42lv3xwrilgg0ka5x96ird9hv-wireshark-qt-4.0.3	647.4M
```
Without the change:
```
$ nix path-info -Sh ./result
/nix/store/2v827qwv7s697w5i6x9a6wd7hn2zjqyy-wireshark-qt-4.0.3	637.6M
```

I think the increase is OK, especially considering that this is a dsktop application.
