From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alsa-lib and alsa-plugins: impurities by default
Date: Fri, 19 Aug 2022 20:02:41 +0000
Message-ID: <187308.c1221050895@nixpkgs.nixlore.dev>
In-Reply-To: <187308@nixpkgs.nixlore.dev>
References: <187308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187308#issuecomment-1221050895
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@L-as it's an impurity that can be removed, and it's an interesting one that if not addressed, just leads to people doing fixes like setting `ALSA_PLUGIN_DIR` for every package that they discover this in. Such as https://github.com/NixOS/nixpkgs/pull/186692 or https://github.com/NixOS/nixpkgs/pull/168004. It may be fine to continue with this pattern of setting `ALSA_PLUGIN_DIR` whenever this is re-discovered in a particular package. I'm just not sure about it. It seemed worth bringing up to get some opinions.
