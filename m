From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape missing icons
Date: Sat, 29 Apr 2023 13:45:35 +0000
Message-ID: <228730.c1528792634@nixpkgs.nixlore.dev>
In-Reply-To: <228730@nixpkgs.nixlore.dev>
References: <228730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228730#issuecomment-1528792634
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really, the selected icon theme depends on user configuration. At best you could create a dummy `hicolor` theme and fill it with icons, since most icon themes extend the empty `hicolor` theme. But you would need to come up with icons you want to use. This is especially hard since [icon-naming-spec](https://specifications.freedesktop.org/icon-naming-spec/icon-naming-spec-latest.html) is dead nowadays – none of the icons used by Inkscape by default are listed there.

See also https://github.com/NixOS/nixpkgs/pull/43150#issuecomment-450056204 for more context.
