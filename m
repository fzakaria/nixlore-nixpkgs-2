From: "brcha" <brcha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DaVinci Resolve crashes
Date: Mon, 19 Dec 2022 21:58:14 +0000
Message-ID: <186116.c1358454886@nixpkgs.nixlore.dev>
In-Reply-To: <186116@nixpkgs.nixlore.dev>
References: <186116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186116#issuecomment-1358454886
X-GitHub-Login: brcha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you include your ~/.local/share/DaVinciResolve/logs/ResolveDebug.txt file? I had the similar problem and it was fixed by correcting the QT_PLUGIN_PATH in davinci-resolve package. Perhaps your problem is related.
