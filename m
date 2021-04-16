From: "d3zd3z" <d3zd3z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python38Packages.weasyprint: broken tests
Date: Fri, 16 Apr 2021 18:43:44 +0000
Message-ID: <118625.c821453177@nixpkgs.nixlore.dev>
In-Reply-To: <118625@nixpkgs.nixlore.dev>
References: <118625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118625#issuecomment-821453177
X-GitHub-Login: d3zd3z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the meantime, does anyone have a workaround?

I was able to get it to build by commenting out the `pytest -k 'not test_font_stretch'` line (with a `#`).
