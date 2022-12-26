From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mir: init at 2.11.0
Date: Mon, 26 Dec 2022 23:22:34 +0000
Message-ID: <207534.c1365506651@nixpkgs.nixlore.dev>
In-Reply-To: <207534@nixpkgs.nixlore.dev>
References: <207534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207534#issuecomment-1365506651
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have any knowledge about Mir so I can't judge if everything works & is configured correctly, but it seems like a demo atop your current display server with your preferred terminal emulator can be started with the following (replace `kitty` with whatever terminal you wish to use ofc, YMMV):
```sh
miral-app -kiosk -terminal kitty
```

FWIW it seems to launch:

https://user-images.githubusercontent.com/23431373/209588012-2e998a4c-7f65-4e21-b734-9f1f5e65350d.mp4
