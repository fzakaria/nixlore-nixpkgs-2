From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubioath-desktop: drop as has been replaced by upstream
Date: Sun, 27 Nov 2022 17:34:31 +0000
Message-ID: <202411.c1328301473@nixpkgs.nixlore.dev>
In-Reply-To: <202411@nixpkgs.nixlore.dev>
References: <202411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202411#issuecomment-1328301473
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`yubikey-manager` provides a `ykman` binary, which you can use to list all available TOTPs and get codes for individual ones.

 - Use `ykman oath accounts list` to get the list.
 - Use `ykman oath accounts code <name>` to display the code. If a touch is required, the CLI will prompt you to do so.
