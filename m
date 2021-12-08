From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Wed, 08 Dec 2021 05:33:17 +0000
Message-ID: <95831.c988513810@nixpkgs.nixlore.dev>
In-Reply-To: <95831@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#issuecomment-988513810
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd will create them for you, use RunTimeDirectory= and StateDirectory=
options, along with DynamicUser. You can ripgrep nixos/modules/services
for some examples.
