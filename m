From: "bastimeyer" <bastimeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink-twitch-gui-bin: fix missing player error
Date: Fri, 13 Aug 2021 10:53:30 +0000
Message-ID: <133568.c898372061@nixpkgs.nixlore.dev>
In-Reply-To: <133568@nixpkgs.nixlore.dev>
References: <133568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133568#issuecomment-898372061
X-GitHub-Login: bastimeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is vlc a hard dependency of either streamlink or streamlink-gui?

As said, neither have it as a hard dependency. Both let you choose whichever player you want, and Streamlink defaults to `vlc` (read from `PATH`) if no `--player` has been set via its CLI or via its config file(s). Streamlink Twitch GUI defaults to the default behavior of Streamlink, so it doesn't have any player dependencies at all and you shouldn't set one here.
