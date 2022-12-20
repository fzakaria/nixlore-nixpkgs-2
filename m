From: "Lysanleo" <Lysanleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jetbrains IDEA crash on start
Date: Tue, 20 Dec 2022 08:40:10 +0000
Message-ID: <206110.c1359010467@nixpkgs.nixlore.dev>
In-Reply-To: <206110@nixpkgs.nixlore.dev>
References: <206110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206110#issuecomment-1359010467
X-GitHub-Login: Lysanleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested on unstable with sway (Wayland) and it works fine. Keep in mind if you guys use Wayland then the `_JAVA_AWT_WM_NONREPARENTING=1;` env variable must be set

thx, I did use gnome with Wayland and I've tried set this env variable with `environment.variable`, but the idea still didn't shown up.
