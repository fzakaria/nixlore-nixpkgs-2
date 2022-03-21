From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: wrap pipewire-pulse with pulseaudio
Date: Mon, 21 Mar 2022 15:40:01 +0000
Message-ID: <165125.c1074056309@nixpkgs.nixlore.dev>
In-Reply-To: <165125@nixpkgs.nixlore.dev>
References: <165125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165125#issuecomment-1074056309
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [upstream commit that introduced this](https://gitlab.freedesktop.org/pipewire/pipewire/-/merge_requests/1161) says that "in the worst-case scenario, the module just won't be loaded on startup". Other than the annoying error message and the lack of a null sink (a fallback output device in case the user has no real output devices), `pipewire-pulse` should be working fine without this patch. What other errors are people seeing? I'd bet any other errors are unlikely to be fixed by this change.
