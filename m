From: "BenediktBroich" <BenediktBroich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audio-sharing: init at 0.2.2
Date: Mon, 09 Oct 2023 14:27:09 +0000
Message-ID: <259976.c1753118891@nixpkgs.nixlore.dev>
In-Reply-To: <259976@nixpkgs.nixlore.dev>
References: <259976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259976#issuecomment-1753118891
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@linsui Pipewire does not work see  [ISSUE](https://gitlab.gnome.org/World/AudioSharing/-/issues/16).

But `sound = { enable = true; };` does.

Code: [Issue](https://gitlab.gnome.org/World/AudioSharing/-/blob/main/src/app.rs#L153)
