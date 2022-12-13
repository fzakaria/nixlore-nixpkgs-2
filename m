From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Tue, 13 Dec 2022 14:11:05 +0000
Message-ID: <204198.c1348648530@nixpkgs.nixlore.dev>
In-Reply-To: <204198@nixpkgs.nixlore.dev>
References: <204198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198#issuecomment-1348648530
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Define "minimal", "headless" and "full"

What about `small` instead of a polemical `minimal` attribute name?

> Should "full" have a lib output? 

`lib` should be an output by itself, mostly independent from `bin` files.
