From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password-gui: fix crash opening file selector
Date: Sat, 24 Sep 2022 12:11:25 +0000
Message-ID: <192370.c1256954863@nixpkgs.nixlore.dev>
In-Reply-To: <192370@nixpkgs.nixlore.dev>
References: <192370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192370#issuecomment-1256954863
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After further debugging, even on the latest stable/beta, it always crashes under Sway for me, whilst from i3 when I launch 1Password from termite (GTK app) it works fine, but if I try to launch it from xterm or dmenu (where `XDG_DATA_DIRS` doesn't include the gsettings-schemas from GTK), it'll crash.
