From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacious: add support for GTK2
Date: Mon, 17 Jan 2022 17:28:53 +0000
Message-ID: <155396.c1014761100@nixpkgs.nixlore.dev>
In-Reply-To: <155396@nixpkgs.nixlore.dev>
References: <155396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155396#issuecomment-1014761100
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are we still interested in adding GTK **2** support to packages? Especially by default.
> 
> Your screenshot literally says ![image](https://user-images.githubusercontent.com/4971975/149814387-a3bc3240-9e02-4b7d-901c-53749e1b2bce.png)

Yeah, still this is the official supported default build from audacious folks itself (see that the `--disable-gtk` flag, that is necessary to build without GTK, is needed, otherwise the Qt5-only build fails). So I think it is worth following upstream as close as possible.
