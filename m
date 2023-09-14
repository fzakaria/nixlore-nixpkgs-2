From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/yubikey-touch-detector: init
Date: Thu, 14 Sep 2023 06:21:04 +0000
Message-ID: <254947.c1718830497@nixpkgs.nixlore.dev>
In-Reply-To: <254947@nixpkgs.nixlore.dev>
References: <254947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254947#issuecomment-1718830497
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for the socket unit, it should be `wantedBy = [ "sockets.target" ];` but otherwise good to go!

Ah, thanks! Updated.
