From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender missing "requests" python library for add-ons
Date: Sun, 06 Sep 2020 08:48:33 +0000
Message-ID: <97250.c687728607@nixpkgs.nixlore.dev>
In-Reply-To: <97250@nixpkgs.nixlore.dev>
References: <97250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97250#issuecomment-687728607
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround (fix?) seems to be

```
nix-shell -p python3Packages.requests --run blender
```
