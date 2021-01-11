From: "neonfuz" <neonfuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: clicking links does not open them in browser
Date: Mon, 11 Jan 2021 03:40:31 +0000
Message-ID: <108995.c757608489@nixpkgs.nixlore.dev>
In-Reply-To: <108995@nixpkgs.nixlore.dev>
References: <108995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108995#issuecomment-757608489
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh here we go, I ran `strace Discord 2>&1 | grep discordapp` and tried to open an image and got (truncated full image url)
```
xdg-open: no method available for opening 'https://cdn.discordapp.com/attachments/...'
```
However running xdg-open <url> with the url it gave opens the image in firefox fine
