From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkFlutterApp does not respect preBuild and preInstall
Date: Sun, 01 Jan 2023 17:15:44 +0000
Message-ID: <208634.c1368491573@nixpkgs.nixlore.dev>
In-Reply-To: <208634@nixpkgs.nixlore.dev>
References: <208634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208634#issuecomment-1368491573
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to set it to e.g. just "packages/gui_app" I think. It might need to be "source/packages/gui_app" though.
