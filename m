From: "obfusk" <obfusk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jiten: init at 1.0.0
Date: Sat, 20 Feb 2021 16:53:35 +0000
Message-ID: <110900.c782714054@nixpkgs.nixlore.dev>
In-Reply-To: <110900@nixpkgs.nixlore.dev>
References: <110900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110900#issuecomment-782714054
X-GitHub-Login: obfusk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ModuleNotFoundError: No module named 'webview'

Because the gui is optional and depends on `pywebview` I've removed the `jiten-gui` script from the package and improved the error message a bit.
