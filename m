From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] pulseaudio: 14.2 -> 15.0, switch to meson, enable tests
Date: Sat, 26 Mar 2022 15:00:47 +0000
Message-ID: <160097.c1079711014@nixpkgs.nixlore.dev>
In-Reply-To: <160097@nixpkgs.nixlore.dev>
References: <160097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160097#issuecomment-1079711014
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One deprecation that should be included in this PR though is the deprecation of `pulseaudio-modules-bt`, see. https://github.com/EHfive/pulseaudio-modules-bt/issues/154

That module's function has been superseeded by pulseaudio-15 upstream and also has been abandoned.
