From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipewire: 0.3.36 -> 0.3.38
Date: Thu, 30 Sep 2021 19:16:50 +0000
Message-ID: <139451.c931595673@nixpkgs.nixlore.dev>
In-Reply-To: <139451@nixpkgs.nixlore.dev>
References: <139451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139451#issuecomment-931595673
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed to `readline81` for now, that seems to be the latest one on unstable and 21.05. With this pw-cli builds again & works as far as I can tell.

I also dropped the explicit build flag for examples now that pipewire-media-session has been split out to its own component (controlled by the session-manager build flag).
