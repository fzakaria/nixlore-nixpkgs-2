From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove `python3Packages.ambee` package
Date: Sat, 12 Jun 2021 20:01:36 +0000
Message-ID: <126677.c860101945@nixpkgs.nixlore.dev>
In-Reply-To: <126677@nixpkgs.nixlore.dev>
References: <126677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126677#issuecomment-860101945
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to honor the author's request but as long as the `ambee` integration is shipped by Home Assistant and has [`ambee` ](https://github.com/frenck/python-ambee) as [dependency](https://github.com/home-assistant/core/blob/dev/homeassistant/components/ambee/manifest.json#L6) this is not possible. 

This package can be removed from Nix if the `ambee` dependency is removed from Home Assistant or the whole `ambee` integration is shipped as "custom component".
