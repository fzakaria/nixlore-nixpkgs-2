From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 82 and firefox-bin 82 do not run under Wayland when LTO is enabled
Date: Thu, 22 Oct 2020 23:58:25 +0000
Message-ID: <101429.c714824897@nixpkgs.nixlore.dev>
In-Reply-To: <101429@nixpkgs.nixlore.dev>
References: <101429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101429#issuecomment-714824897
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I unset DISPLAY then I get the same error for `GDK_BACKEND=wayland`, just with an empty display. I have no idea where this is coming from. This is probably a NixOS thing since Firefox runs perfectly fine in Wayland under arch
