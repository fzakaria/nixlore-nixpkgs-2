From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixgame: init at 0.10.9
Date: Thu, 14 Nov 2024 21:03:52 +0000
Message-ID: <228934.r2436833094@nixpkgs.nixlore.dev>
In-Reply-To: <228934@nixpkgs.nixlore.dev>
References: <228934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228934#pullrequestreview-2436833094
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Build fails with
```
/nix/store/irgiz22apn8bhwhpbf8vrdsy6pnd12w3-binutils-2.43.1/bin/ld: cannot find -lallegro_acodec-5: No such file or directory
/nix/store/irgiz22apn8bhwhpbf8vrdsy6pnd12w3-binutils-2.43.1/bin/ld: cannot find -lallegro_image-5: No such file or directory
/nix/store/irgiz22apn8bhwhpbf8vrdsy6pnd12w3-binutils-2.43.1/bin/ld: cannot find -lallegro_primitives-5: No such file or directory
/nix/store/irgiz22apn8bhwhpbf8vrdsy6pnd12w3-binutils-2.43.1/bin/ld: cannot find -lallegro_ttf-5: No such file or directory
```
