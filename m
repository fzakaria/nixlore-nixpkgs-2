From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam-run: ALSA issues / no sound
Date: Tue, 13 Jun 2023 21:27:38 +0000
Message-ID: <118448.c1590048832@nixpkgs.nixlore.dev>
In-Reply-To: <118448@nixpkgs.nixlore.dev>
References: <118448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118448#issuecomment-1590048832
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else running into this issue and finding this thread, I solved this exact problem by setting `services.pipewire.alsa.support32Bit = true;`.
