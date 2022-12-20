From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jetbrains IDEA crash on start
Date: Tue, 20 Dec 2022 07:25:47 +0000
Message-ID: <206110.c1358941876@nixpkgs.nixlore.dev>
In-Reply-To: <206110@nixpkgs.nixlore.dev>
References: <206110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206110#issuecomment-1358941876
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested on unstable with sway (Wayland) and it works fine.
Keep in mind if you guys use Wayland then the `_JAVA_AWT_WM_NONREPARENTING=1;` env variable must be set
