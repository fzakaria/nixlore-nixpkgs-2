From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferdi: 5.6.2 -> 5.6.3
Date: Wed, 17 Nov 2021 00:28:48 +0000
Message-ID: <145569.c970926564@nixpkgs.nixlore.dev>
In-Reply-To: <145569@nixpkgs.nixlore.dev>
References: <145569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145569#issuecomment-970926564
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this update, I can't open Ferdi by left clicking the icon in the tray menu and even right click in the menu "Show Ferdi" doesn't show the window. Only calling it with dmenu/rofi or from terminal works to open then window when ferdi is running but in minimized to tray.

Running it from terminal and clicking the tray icon show:
`TypeError: Cannot read properties of undefined (reading 'isMinimized')
    at Object.<anonymous> (/nix/store/8f0h8kmzkmvypmy4fzwdiqg3l5blc3vh-ferdi-5.6.3/opt/Ferdi/resources/app.asar/lib/Tray.js:1:1853)` (Fixed in: https://github.com/getferdi/ferdi/releases/tag/v5.6.4-nightly.7)

Should we update to the nightly, revert the update or wait for 5.6.4? :)
