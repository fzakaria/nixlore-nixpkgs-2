From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssmtp: authPassFile not working
Date: Sun, 17 Jan 2021 16:21:07 +0000
Message-ID: <104502.c761838014@nixpkgs.nixlore.dev>
In-Reply-To: <104502@nixpkgs.nixlore.dev>
References: <104502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104502#issuecomment-761838014
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `echo -n "password" > file` to avoid the trailing newline.
To check whether there's one, use `cat -e file`; with this command, newlines are displayed as `$`.
