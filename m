From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replace wpa_supplicant with iwd in the (minimal) iso image
Date: Wed, 02 Dec 2020 00:58:46 +0000
Message-ID: <105560.c736917534@nixpkgs.nixlore.dev>
In-Reply-To: <105560@nixpkgs.nixlore.dev>
References: <105560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105560#issuecomment-736917534
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also there is also the size argument to be had, where `wpa_supplicant` comes in at just 3M from what I can tell.

```
❯ nix path-info -s /nix/store/1lv02j5dc9h8x889k4rhqqhx3d8clg6j-wpa_supplicant-2.9
/nix/store/1lv02j5dc9h8x889k4rhqqhx3d8clg6j-wpa_supplicant-2.9	    3172864
```
