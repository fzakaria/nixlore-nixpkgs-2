From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 26.1.2 -> 27.0.0
Date: Wed, 02 Jun 2021 11:48:00 +0000
Message-ID: <125261.r674092086@nixpkgs.nixlore.dev>
In-Reply-To: <125261@nixpkgs.nixlore.dev>
References: <125261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125261#pullrequestreview-674092086
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

At first I thought the PipeWire support wasn't working as no PipeWire capture showed up. However the trick is that PipeWire support is only enabled on Wayland so you need to set `QT_QPA_PLATFORM=wayland`. After that the interface is super buggy but you can capture from PipeWire sources. 🤷

Reviewed-by: kevincox <kevincox@users.noreply.github.com>
