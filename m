From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zbar: disable dbus by default because the implementation is buggy
Date: Sun, 31 Oct 2021 20:41:49 +0000
Message-ID: <143039.c955788166@nixpkgs.nixlore.dev>
In-Reply-To: <143039@nixpkgs.nixlore.dev>
References: <143039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143039#issuecomment-955788166
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and also it happens not only with the `zbarcam` tool, but with the “pure” `zbarimg` as well, which is another indication that the code is buggy.

Honestly, having a hard dbus server dependency for a simple library tool to decode qr codes from images is kind of worrying feature creep.
