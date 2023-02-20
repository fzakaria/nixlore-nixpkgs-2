From: "Zaechus" <Zaechus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libopusfile not found on lutris
Date: Mon, 20 Feb 2023 07:26:46 +0000
Message-ID: <198581.c1436475598@nixpkgs.nixlore.dev>
In-Reply-To: <198581@nixpkgs.nixlore.dev>
References: <198581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198581#issuecomment-1436475598
X-GitHub-Login: Zaechus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, the following workaround works:
```
(lutris.override {
  extraPkgs = pkgs: [ opusfile SDL2_net ]; # fix dosbox
})
```
