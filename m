From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinta: 1.7.1 -> 2.0
Date: Tue, 04 Jan 2022 01:06:49 +0000
Message-ID: <153364.c1004458107@nixpkgs.nixlore.dev>
In-Reply-To: <153364@nixpkgs.nixlore.dev>
References: <153364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153364#issuecomment-1004458107
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then I am thoroughly confused it does print that warning for me when I clear the `GDK_PIXBUF_MODULE_FILE` and Pinta does not set it in the wrapper (though icons are curiously displayed, maybe they are PNGs).

The runtime icons seems to be all PNG:
- https://github.com/PintaProject/Pinta/tree/d1223fba657c1764cb77203853e40a14ef13211f/Pinta.Resources/icons/hicolor/16x16/actions
- https://github.com/PintaProject/Pinta/tree/d1223fba657c1764cb77203853e40a14ef13211f/Pinta.Resources/icons/hicolor/16x16/status

The only SVG icons seems to be for desktop: https://github.com/PintaProject/Pinta/tree/d1223fba657c1764cb77203853e40a14ef13211f/xdg/scalable

I can still set this if you think it makes sense, however I can't reproduce this issue you said here.

BTW, I am using the Arc icon-theme. Maybe some base icon this program depends on Adwaita is a SVG while Arc is PNG?
