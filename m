From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grafana: drop insecure default secrets
Date: Wed, 02 Nov 2022 22:58:51 +0000
Message-ID: <198113.c1301469899@nixpkgs.nixlore.dev>
In-Reply-To: <198113@nixpkgs.nixlore.dev>
References: <198113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198113#issuecomment-1301469899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 would you agree with removing the assertions? Then it'd be fine by me.

I am not sure if the module then would error out or the default credentials are used implicitly. Either is fine for me as long as the default credentials are not used when the module is enabled.
Feel free to pick this up in the other PR since I am not sure if I have time to test this in the next days.
