From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape missing icons
Date: Sat, 29 Apr 2023 23:24:01 +0000
Message-ID: <228730.c1528894844@nixpkgs.nixlore.dev>
In-Reply-To: <228730@nixpkgs.nixlore.dev>
References: <228730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228730#issuecomment-1528894844
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, if I understand the specification https://specifications.freedesktop.org/icon-theme-spec/icon-theme-spec-latest.html correctly, it is possible by copying e.g. the adwaita theme in a hicolor folder (the hicolor theme being the fallback theme), and add this folder in XDG_DATA_DIRS in inkscape's wrapper, last in the list to be sure that we pick it when no better alternative exists. Am I missing something?
