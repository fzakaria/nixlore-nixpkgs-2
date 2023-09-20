From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: add nginx option
Date: Wed, 20 Sep 2023 14:34:40 +0000
Message-ID: <255776.c1727858084@nixpkgs.nixlore.dev>
In-Reply-To: <255776@nixpkgs.nixlore.dev>
References: <255776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255776#issuecomment-1727858084
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This leads to paths like `https://wiki.example.com/index.php/Main_page`, whereas we should probably follow what Wikipedia does, which is `/wiki/Main_page`. Pretty URLs and such.
