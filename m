From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome SIGTRAP when a window is moved in the activities view
Date: Sat, 27 May 2023 11:54:49 +0000
Message-ID: <234408.c1565370446@nixpkgs.nixlore.dev>
In-Reply-To: <234408@nixpkgs.nixlore.dev>
References: <234408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234408#issuecomment-1565370446
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the aforementioned issue was already fixed [four years ago](https://gitlab.gnome.org/GNOME/mutter/-/commit/e741adb82e18fff557cb95185756f56ca7afcf3d). Hoping this is another instance of it, you could try patching mutter similarly for the three other occurrences of `XFreeCursor`:

https://gitlab.gnome.org/search?search=XFreeCursor&nav_source=navbar&project_id=547&group_id=8&search_code=true
