From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.snuffleupagus: init at 0.7.0
Date: Mon, 26 Apr 2021 08:50:04 +0000
Message-ID: <120699.c826642404@nixpkgs.nixlore.dev>
In-Reply-To: <120699@nixpkgs.nixlore.dev>
References: <120699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120699#issuecomment-826642404
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @etu I have no idea what these build failures are, or how to reproduce them. Do you know how I could reproduce them locally? Then I can try to fix things.

This is how to build them for each PHP version:
```
nix-build -A php73.extensions.snuffleupagus -A php74.extensions.snuffleupagus -A php80.extensions.snuffleupagus
```

The 7.4 version seems to work, but we have different failures on 8.0 and 7.3 :slightly_smiling_face:
