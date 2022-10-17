From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Installer unable to find disk device
Date: Mon, 17 Oct 2022 02:27:38 +0000
Message-ID: <196335.c1280188715@nixpkgs.nixlore.dev>
In-Reply-To: <196335@nixpkgs.nixlore.dev>
References: <196335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196335#issuecomment-1280188715
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I've noticed the issue. It's a combination of multiple things. The partition not being detected is an issue with kpmcore not working in unstable after some newer commits. Would be fixed by https://github.com/NixOS/nixpkgs/pull/191822.

Some issues with locales being inputted incorrectly would be fixed by https://github.com/NixOS/nixpkgs/pull/193041.
