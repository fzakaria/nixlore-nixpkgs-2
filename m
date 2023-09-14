From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop-1.11.33 crashes on startup with Wayland
Date: Thu, 14 Sep 2023 15:12:32 +0000
Message-ID: <238416.c1719648586@nixpkgs.nixlore.dev>
In-Reply-To: <238416@nixpkgs.nixlore.dev>
References: <238416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238416#issuecomment-1719648586
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed my override to explicitly use `electron_26` for building `element-desktop` (version 1.11.40 currently) and it seems to work fine. Still on amdgpu and wayland (sway). It does consistently segfault when quitting but that's not exactly a big issue.
