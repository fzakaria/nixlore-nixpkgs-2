From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.applet-window-appmenu: init at unstable-2022-06-27
Date: Sat, 07 Oct 2023 21:53:26 +0000
Message-ID: <259478.c1751826212@nixpkgs.nixlore.dev>
In-Reply-To: <259478@nixpkgs.nixlore.dev>
References: <259478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259478#issuecomment-1751826212
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> codewise LGTM, not sure how to test this

When using KDE Plasma, add this to environment.systemPackages, install, and add as a widget to a panel. The widget will be called "Window AppMenu". It'll look something like [this](https://ibb.co/JFfFtGz).
