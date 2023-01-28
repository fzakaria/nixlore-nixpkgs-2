From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser crashes on file dialog
Date: Sat, 28 Jan 2023 19:39:37 +0000
Message-ID: <168484.c1407471347@nixpkgs.nixlore.dev>
In-Reply-To: <168484@nixpkgs.nixlore.dev>
References: <168484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168484#issuecomment-1407471347
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, the workaround of @ivan-pop also works for me. I use `qt.platformTheme` from Home Manager which is setting the mentioned environment variables and was causing this bug. I do think that more people are using this setting so it would be important to know if this bug is solely related to `qutebrowser` or if it also affects other Qt applications.
