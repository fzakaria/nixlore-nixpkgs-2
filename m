From: "jeffutter" <jeffutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: erlang and elixir broken on macOS Sonoma
Date: Thu, 28 Sep 2023 20:51:52 +0000
Message-ID: <257880.c1739986787@nixpkgs.nixlore.dev>
In-Reply-To: <257880@nixpkgs.nixlore.dev>
References: <257880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257880#issuecomment-1739986787
X-GitHub-Login: jeffutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there's something broken with the JIT on OTP25: https://github.com/erlang/otp/issues/7687#issuecomment-1737184968
The comment includes compiler options as a workaround. Hopefully, the workaround won't be needed and a fix will be released upstream.
