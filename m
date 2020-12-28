From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: We should make all .desktop files executable
Date: Mon, 28 Dec 2020 21:01:22 +0000
Message-ID: <107826.c751862911@nixpkgs.nixlore.dev>
In-Reply-To: <107826@nixpkgs.nixlore.dev>
References: <107826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107826#issuecomment-751862911
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed that firefox.desktop also don't use absolute path (btw I'm using `firefox-bin` and `thunderbird-bin` instead of `firefox` and `thunderbird`):

FWIW, I think the note about absolute paths in the `kio` source code is referring to the absolute path of the `.desktop` file. I don't think it cares about the path on the `Exec=` line. (The link to the `kdelibs` source code is KDE 4.)
