From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: Fix launching flatpaks with `DBusActivatable=true`
Date: Thu, 23 Mar 2023 19:30:58 +0000
Message-ID: <222678.c1481779133@nixpkgs.nixlore.dev>
In-Reply-To: <222678@nixpkgs.nixlore.dev>
References: <222678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222678#issuecomment-1481779133
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How it is not solution to https://github.com/NixOS/nixpkgs/issues/138956? It changes the same hardcoded path `export_desktop_file` as your patch does. Or do the user services that would be produced by this do not respect `PATH` from the session environment (which would almost certainly contain `flatpak`)?
