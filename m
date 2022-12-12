From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wire-desktop blocks UI with login screen
Date: Mon, 12 Dec 2022 20:53:02 +0000
Message-ID: <205707.c1347312288@nixpkgs.nixlore.dev>
In-Reply-To: <205707@nixpkgs.nixlore.dev>
References: <205707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205707#issuecomment-1347312288
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks interesting:

> Could not initialize app version '2022.11.30.09.39' - Electron 'Linux' '3.29.2997': Cannot open in multiple tabs simultaneously [object Object]", source: https://app.wire.com/min/vendor.js?2022.11.30.09.39 (55)
[348733:1213/093449.242829:INFO:CONSOLE(55)] "%c@wireapp/webapp/App%c [2022-12-12 20:34:49] color:#2e8ed2; font-weight:bold;  Redirecting to login after connectivity verification. Reason: multiple_tabs", source: https://app.wire.com/min/vendor.js?2022.11.30.09.39 (55)
   @wireapp/desktop/ElectronWrapperInit [2022-12-12 20:34:49] Navigating inside <webview>. URL: https://app.wire.com/auth/?hl=en&enableLogging=%40wireapp%2F*&id=deadbeef-dead-beef-dead-beefdeadbeef
