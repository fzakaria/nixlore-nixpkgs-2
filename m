From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana-loki: 2.2.1 -> 2.3.0
Date: Sun, 08 Aug 2021 02:56:54 +0000
Message-ID: <133011.c894734874@nixpkgs.nixlore.dev>
In-Reply-To: <133011@nixpkgs.nixlore.dev>
References: <133011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133011#issuecomment-894734874
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt @maxeaubrey 
This is some quality review! Thank you!
I've done the changes pointed out.
I've pinned go to the 1.16 version, just so that when they want to upgrade the default go modules, it doesn't affect this package unintendedly.

The loki version command has been restored to what it was. (it was just a path change).
