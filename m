From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webfontkitgenerator: init at 1.0.3
Date: Fri, 12 May 2023 13:52:17 +0000
Message-ID: <208409.c1545784700@nixpkgs.nixlore.dev>
In-Reply-To: <208409@nixpkgs.nixlore.dev>
References: <208409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208409#issuecomment-1545784700
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you update to 1.0.3, you will no longer need the `postinstall.py` changes and `gtk4-update-icon-cache` will be supported rather than just `gtk-update-icon-cache` from GTK 3:

https://github.com/rafaelmardojai/webfont-kit-generator/commit/fa340d705ad9011ffd58a812d4fb9240e4bdf8ec
