From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: 2021.4.1 -> 2021.4.2
Date: Fri, 09 Apr 2021 23:48:59 +0000
Message-ID: <118943.c817030955@nixpkgs.nixlore.dev>
In-Reply-To: <118943@nixpkgs.nixlore.dev>
References: <118943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118943#issuecomment-817030955
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, I apparently forgot to build `python3Packages.pykodi`. It had a rather long dependency chain that needed updates, so for good measure we now have kodi component tests.
