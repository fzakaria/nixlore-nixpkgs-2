From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium is missing pipewire / #enable-webrtc-pipewire-capturer flag
Date: Sat, 06 Jun 2020 09:05:34 +0000
Message-ID: <89528.c640016337@nixpkgs.nixlore.dev>
In-Reply-To: <89528@nixpkgs.nixlore.dev>
References: <89528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89528#issuecomment-640016337
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jsravn you should be able to cherry-pick the [pipewire patch from above](https://github.com/NixOS/nixpkgs/pull/89611) to not have to manually add this to $PATH.
