From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter 2.10.1 : non functioning `flutter devices`
Date: Mon, 26 Jun 2023 16:52:06 +0000
Message-ID: <167735.c1607856911@nixpkgs.nixlore.dev>
In-Reply-To: <167735@nixpkgs.nixlore.dev>
References: <167735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167735#issuecomment-1607856911
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved already.
```
nix-shell -p flutter2
flutter devices
```
Doesn't error out.
