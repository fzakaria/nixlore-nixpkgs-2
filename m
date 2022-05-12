From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Thu, 12 May 2022 13:11:24 +0000
Message-ID: <95412.c1124976208@nixpkgs.nixlore.dev>
In-Reply-To: <95412@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#issuecomment-1124976208
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The schema is likely in a subdirectory to avoid conflicts. For programs, the wrapper adds the subdirectory to `XDG_DATA_DIRS` but that obviously does not apply to libraries.

You're right. I suppose, going the way of glib-networking and patching this library to hardcode the schema path would be the optimal way.
