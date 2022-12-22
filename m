From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuring airscan (sane) stopped working
Date: Thu, 22 Dec 2022 15:00:16 +0000
Message-ID: <207262.c1362940848@nixpkgs.nixlore.dev>
In-Reply-To: <207262@nixpkgs.nixlore.dev>
References: <207262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207262#issuecomment-1362940848
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using both `environment.etc.NAME.text =` and `...NAME.source =` results in an error/warning at build time, but it doesn't prevent successful activation:
```
mismatched duplicate entry /nix/store/53ripqqlc2v04yw7bwig5ghnjm0lni7s-sane-airscan-0.99.27/etc/sane.d/airscan.conf <-> /nix/store/jff7kyr11n0s6ifd3bn0l9f1nwbwarq9-airscan.conf
/build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 27: continue: only meaningful in a `for', `while', or `until' loop
```
Btw, you wrote `etc.environment` (wrong order) in the first post :-)
