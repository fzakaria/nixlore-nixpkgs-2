From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrythm: 1.0.0-beta.4.9.1 -> 1.0.0-beta.4.12.5
Date: Thu, 07 Sep 2023 02:43:27 +0000
Message-ID: <253765.c1709396003@nixpkgs.nixlore.dev>
In-Reply-To: <253765@nixpkgs.nixlore.dev>
References: <253765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253765#issuecomment-1709396003
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.0.0-beta.4.12.34 needs a newer GTK version than we have in nixpkgs.

> Dependency gtk4 found: NO found 4.10.4 but need: '>=4.13'

GTK 4.13.0 is also still unstable.

https://www.gtk.org/
https://gitlab.gnome.org/GNOME/gtk/-/tags

@Nyabinary we could update to the latest zrythm version compatible with the dependencies in nixpkgs. would that be helpful?

@bobby285271 @jtojnar updating gtk4 to latest stable (4.12.1) is a bigger project, right? is there a plan or issue to follow?
