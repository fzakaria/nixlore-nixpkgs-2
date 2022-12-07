From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lv_img_conv: init at 0.4.0
Date: Wed, 07 Dec 2022 09:40:10 +0000
Message-ID: <204924.c1340662444@nixpkgs.nixlore.dev>
In-Reply-To: <204924@nixpkgs.nixlore.dev>
References: <204924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204924#issuecomment-1340662444
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt Thanks for the suggestion! Is `buildNpmPackage` the recommended way of adding packages nowadays, has the override mchanism been deprecated? This package requires `ts-node` and the native depencies of `node-canvas`, which are built using gyp. I'll see what  can do.
