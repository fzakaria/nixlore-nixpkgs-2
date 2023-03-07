From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fastly: fastly compute serve does not work, viceroy not nix'fieid
Date: Tue, 07 Mar 2023 08:41:18 +0000
Message-ID: <219897.c1457768796@nixpkgs.nixlore.dev>
In-Reply-To: <219897@nixpkgs.nixlore.dev>
References: <219897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219897#issuecomment-1457768796
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should package it and adjust the PATH of fastly to find it. For Auto Update we should make a PR to allow disabling that feature and enable that by default with nix
