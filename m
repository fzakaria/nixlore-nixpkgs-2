From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Roc Toolkit
Date: Tue, 14 Sep 2021 15:57:24 +0000
Message-ID: <129567.c919287235@nixpkgs.nixlore.dev>
In-Reply-To: <129567@nixpkgs.nixlore.dev>
References: <129567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129567#issuecomment-919287235
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pipewire supports pulseaudio tunnels and "simple" network tunnels (AFAIK just PCM samples in a socket using a predetermined format).

But if you would be interested in packaging Roc for NixOS that'd be much appreciated. I can help with the overall packaging stuff and the pipewire side (although pipewire shouldn't require anything beyond adding the roc package as a build input and maybe enabling the roc module with a build flag).
