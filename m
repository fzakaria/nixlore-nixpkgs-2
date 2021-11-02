From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire-media-session: 0.4.0 -> 0.4.1
Date: Tue, 02 Nov 2021 11:43:07 +0000
Message-ID: <144220.c957362072@nixpkgs.nixlore.dev>
In-Reply-To: <144220@nixpkgs.nixlore.dev>
References: <144220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144220#issuecomment-957362072
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone is wondering why it has pipewire in the commit message, it is because `pipewire`’s `updateScript` updates `pipewire-media-session`. We should probably move that into `pipewire-media-session`’s `updateScript`. cc @jansol
