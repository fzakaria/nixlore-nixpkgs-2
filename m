From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: less / lesspipe: no strings command when decompressing brotli file.
Date: Mon, 13 Feb 2023 00:35:13 +0000
Message-ID: <216087.c1427181883@nixpkgs.nixlore.dev>
In-Reply-To: <216087@nixpkgs.nixlore.dev>
References: <216087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216087#issuecomment-1427181883
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to documentation of the app: https://github.com/wofr06/lesspipe#3-required-programs

there's a dozen dependencies we don't explicitly have a dependency on, so there's multitude of bugs that might appear depending on what's on $PATH.
