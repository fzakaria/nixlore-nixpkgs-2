From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to customize manim's LaTeX package
Date: Tue, 29 Apr 2025 17:45:51 +0000
Message-ID: <249566.c2839715776@nixpkgs.nixlore.dev>
In-Reply-To: <249566@nixpkgs.nixlore.dev>
References: <249566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249566#issuecomment-2839715776
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>             (manim.overrideAttrs { texliveInfraOnly = texliveInfraOnly.withPackages (ps: [ ps.mathtools ]); })

My apologies @rasmus-kirk, I believe my example should have said `manim.override` instead of `overrideAttrs`. That should fix your problem.
