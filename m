From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-cli-linux: init at 1.6.0
Date: Sat, 24 Oct 2020 22:27:19 +0000
Message-ID: <101547.c716063420@nixpkgs.nixlore.dev>
In-Reply-To: <101547@nixpkgs.nixlore.dev>
References: <101547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101547#issuecomment-716063420
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a `dbus-send` call in the tool:
https://github.com/pwittchen/spotify-cli-linux/blob/b94bad8f4519c249909c7c9a176adfe2f789e2ca/spotifycli/spotifycli.py#L196-L200

I think it will need a `substituteInPlace` to have the right binary instead of using whatever `dbus-send` is available in the user environment.
