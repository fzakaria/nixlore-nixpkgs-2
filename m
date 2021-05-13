From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libxml2:_2.9.10_=E2=86=92_2.9.12?=
Date: Thu, 13 May 2021 16:39:05 +0000
Message-ID: <122851.c840682651@nixpkgs.nixlore.dev>
In-Reply-To: <122851@nixpkgs.nixlore.dev>
References: <122851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122851#issuecomment-840682651
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, I do not see any significant differenence between the outputs from `HEAD^`:

```
meld /nix/store/gj07cqa5q49xf51q9zs960x6zvswgw61-libxml2-2.9.11-bin /nix/store/p9nc0nywl5gsf6abrrvwl2rb38kxblk6-libxml2-2.9.10-bin
meld /nix/store/7x1fwg7w6iaa9c068w6a9l13jh1vpwcc-libxml2-2.9.11-dev /nix/store/pj89fimswl2c12dazdfy8cyka7037s6r-libxml2-2.9.10-dev
meld /nix/store/3id54cvd1nilkkjqvl0fv05379kdak5w-libxml2-2.9.11 /nix/store/45qs1bg1yyi0paymfw29k8v7bn1hf9xx-libxml2-2.9.10
meld /nix/store/24906ra8dp54pkd1z9sl4jp7mk1iyvqz-libxml2-2.9.11-man /nix/store/g0y841xfkyzb4r8rvzrc31b1l6l3vbaz-libxml2-2.9.10-man
meld /nix/store/2ml2ywgwl8c9swdpyr20v9siwbisvaa6-libxml2-2.9.11-doc /nix/store/ybgi5nrhspxbqm3h1qhr4dgd97nkblqv-libxml2-2.9.10-doc
meld /nix/store/w5qljvry6798g0761yqxrqvg2rirywqr-libxml2-2.9.11-py /nix/store/a9xapy6mhci43r8qai93vgdi5a55wk5y-libxml2-2.9.10-py
```
