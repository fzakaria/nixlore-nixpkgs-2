From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers/teams: add kodi team
Date: Fri, 19 Mar 2021 00:35:12 +0000
Message-ID: <116806.c802415399@nixpkgs.nixlore.dev>
In-Reply-To: <116806@nixpkgs.nixlore.dev>
References: <116806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116806#issuecomment-802415399
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Future work:
- rename some packages so naming is consistent? (I think having a `.` in the `pname` is probably undesirable, also see `controllers.*`)
- "properly" (according to upstream) package `kodi`, `kodi-x11`, `kodi-wayland`, and `kodi-gbm`
  - `kodi` should build with `x11Support`, `waylandSupport`, and `gbmSupport`
  - `kodi-x11`, `kodi-wayland`, and `kodi-gbm` should **only** build with the respective options

Do we know anyone who runs `kodi-gbm` and could do some testing? :thinking:
