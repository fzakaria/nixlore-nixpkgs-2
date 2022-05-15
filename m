From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mosquitto: add bind_interface listener option, fix assertion messages
Date: Sun, 15 May 2022 00:46:45 +0000
Message-ID: <172983.c1126834230@nixpkgs.nixlore.dev>
In-Reply-To: <172983@nixpkgs.nixlore.dev>
References: <172983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172983#issuecomment-1126834230
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not particularly familiar with how the nixos tests work, but it looks like it's just checking that mosquitto is listening on en0. Surely it should check to make sure it's _not_ listening on any other interface as well (such as the loopback interface)?
