From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colemak-dh: init at unstable-2022-08-07
Date: Tue, 09 Aug 2022 00:00:23 +0000
Message-ID: <185664.c1208740733@nixpkgs.nixlore.dev>
In-Reply-To: <185664@nixpkgs.nixlore.dev>
References: <185664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185664#issuecomment-1208740733
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fix the issue discussed on matrix you can do something like this:
```
    for k in ./console/*; do
      substituteInPlace $k \
        --replace 0x1002039 guillemotleft \
        --replace 0x100203a guillemotright
    done
```
