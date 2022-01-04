From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinta: 1.7.1 -> 2.0
Date: Tue, 04 Jan 2022 01:01:28 +0000
Message-ID: <153364.c1004456318@nixpkgs.nixlore.dev>
In-Reply-To: <153364@nixpkgs.nixlore.dev>
References: <153364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153364#issuecomment-1004456318
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can confirm by cleaning the env var from your environment. If it is fixed it **should not** complain like this:
> 
> ```
> $ GDK_PIXBUF_MODULE_FILE= result/bin/pinta
> 
> (Pinta:377297): Gtk-WARNING **: 01:56:00.906: Could not load a pixbuf from /org/gtk/libgtk/theme/Adwaita/assets/check-symbolic.svg.
> This may indicate that pixbuf loaders or the mime database could not be found.
> ```

Huh... So it seems the patch isn't needed. BTW, I confirmed that I don't have this environment variable set in my system.
