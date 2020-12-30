From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chiaki: 1.3.0 -> 2.0.1 & touchpad support
Date: Wed, 30 Dec 2020 18:59:05 +0000
Message-ID: <107983.c752724503@nixpkgs.nixlore.dev>
In-Reply-To: <107983@nixpkgs.nixlore.dev>
References: <107983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107983#issuecomment-752724503
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   By not providing "FindQt5MacExtras.cmake" in CMAKE_MODULE_PATH this project

Add `qtmacextras` to `buildInputs` for darwin
