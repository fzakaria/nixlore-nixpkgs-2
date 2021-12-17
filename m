From: "skogsbrus" <skogsbrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Fri, 17 Dec 2021 09:58:07 +0000
Message-ID: <91218.c996586098@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-996586098
X-GitHub-Login: skogsbrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some datapoints from [21.05 with wayland, gnome, and pipewire](https://github.com/skogsbrus/os):

- Screensharing works on chromium, but the workflow is a bit hacky (first I need to select on os level (pipewire?) settings what to share, then I'm directed to chrome's settings on what to share, and then I'm redirected to the os level popup again). It does work for both windows and fullscreen though, but going through that flow is a bit tedious.
- Screensharing seems to work perfectly on firefox (I don't use it as my default browser though, just tested it this once)
- Screensharing is black when used in slack app

update on the slack thing: https://twitter.com/SlackHQ/status/1445867789865078785
