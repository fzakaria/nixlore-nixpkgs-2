From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gstreamer 1.18.0: Build documentation?
Date: Fri, 25 Sep 2020 16:53:31 +0000
Message-ID: <98769.c699038403@nixpkgs.nixlore.dev>
In-Reply-To: <98769@nixpkgs.nixlore.dev>
References: <98769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98769#issuecomment-699038403
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the gir file already installed by the time the docs are being generated? What lookup path does the hotdoc use? Perhaps we need to add `$dev/share` to `XDG_DATA_DIRS` before installation?
