From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironbar: init at 0.13.0
Date: Mon, 03 Jul 2023 14:36:50 +0000
Message-ID: <241277.c1618472074@nixpkgs.nixlore.dev>
In-Reply-To: <241277@nixpkgs.nixlore.dev>
References: <241277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241277#issuecomment-1618472074
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

quite happy to see a rust bar ! hpoing it would crash less than waybar

Seems like it is based on client/server module but the server seems to die pretty fast , i cant ping it.
```
2023-07-03T14:33:37.394681Z  INFO ironbar: 86: Ironbar version 0.13.0
2023-07-03T14:33:37.394701Z  INFO ironbar: 87: Starting application
2023-07-03T14:33:37.451658Z ERROR ironbar: 170: FileNotFound
2023-07-03T14:33:37.451659Z  INFO ironbar::ipc::server: 36: Starting IPC on /run/user/1000/ironbar-ipc.sock
```
I dont have a config so maybe that's the problem.
