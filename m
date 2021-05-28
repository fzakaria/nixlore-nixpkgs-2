From: "Aathish04" <Aathish04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Fri, 28 May 2021 14:29:35 +0000
Message-ID: <120479.c850459238@nixpkgs.nixlore.dev>
In-Reply-To: <120479@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#issuecomment-850459238
X-GitHub-Login: Aathish04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@friedelino The two commands one can use to invoke ManimCE are `manim` and `manimce`:

https://github.com/ManimCommunity/manim/blob/8f0b12aa8ea89918cf3d36bf1641113b1aa02059/pyproject.toml#L110-L112

 Instead of `manim-com` being the command for it in Nix, I think changing it to `manimce` would make things more consistent.
