From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Fri, 08 Oct 2021 11:08:46 +0000
Message-ID: <100057.c938554817@nixpkgs.nixlore.dev>
In-Reply-To: <100057@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#issuecomment-938554817
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried latest nixos-unstable with this PR. There are still many widgets broken, including digital and analog clocks I mentioned in https://github.com/NixOS/nixpkgs/pull/100057#issuecomment-803449776 , and the memory monitor widget (shows nothing).
Note that on Arch Linux with plasma wayland, they work pretty well.

Also that `firefox` wayland (`MOZ_ENABLE_WAYLAND=1`) shows GTK cursor icons instead of plasma's QT cursors, and the hand icon is missing. Seems some GTK resources are missing under KDE wayland.
On Arch Linux, `firefox` wayland also use GTK cursor icons but the hand icon can be displayed without issue.
