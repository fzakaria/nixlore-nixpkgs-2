From: "DianaOlympos" <DianaOlympos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: make mix interpreter path absolute
Date: Tue, 18 Jul 2023 16:14:05 +0000
Message-ID: <244147.c1640533246@nixpkgs.nixlore.dev>
In-Reply-To: <244147@nixpkgs.nixlore.dev>
References: <244147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244147#issuecomment-1640533246
X-GitHub-Login: DianaOlympos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a limit to the length of a shebang and it has been a problem in the past. It recently broke in a stable kernel release. Some interpreters, like Perl, have a hack in which they go fetch the shebang themselves after being invoked and parse it themselves. rn the behavior if the shebang is too long is to truncate it and run whatever the result is.
