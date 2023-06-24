From: "IPlayZed" <IPlayZed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications icon missing and theme broken
Date: Sat, 24 Jun 2023 17:18:51 +0000
Message-ID: <103016.c1605656147@nixpkgs.nixlore.dev>
In-Reply-To: <103016@nixpkgs.nixlore.dev>
References: <103016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103016#issuecomment-1605656147
X-GitHub-Login: IPlayZed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, it seems that setting QT Wayland variables causes this. After removing them (in my case from environment.d), it works normally. So I think this is a non-Nix thing.
