From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portaudio: reinstate -Wno-error=implicit-const-int-float-conversion
Date: Tue, 27 Jul 2021 18:47:35 +0000
Message-ID: <131550.c887749554@nixpkgs.nixlore.dev>
In-Reply-To: <131550@nixpkgs.nixlore.dev>
References: <131550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131550#issuecomment-887749554
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion it's better to patch out -Werror. Every compiler upgrade will bring new errors otherwise.
