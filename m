From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Add xdg-utils/bin to PATH
Date: Fri, 18 Feb 2022 10:08:08 +0000
Message-ID: <160462.c1044267105@nixpkgs.nixlore.dev>
In-Reply-To: <160462@nixpkgs.nixlore.dev>
References: <160462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160462#issuecomment-1044267105
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One issue I see is that `xdg-open` may not be sufficient – based on what your system, you might also need stuff like `gio` or `kio` programs, `shared-mime-info`, etc. Modern apps have many expectations what is available (especially around various XDG services). Desktop environments like GNOME Shell or Plasma should have you covered but when using Sway, you are on your own. That is why I would rather add NixOS documentation on how to configure your system to be “XDG compliant” (even though there is not any concrete thing). We could even add a XDG base module but then I am not sure people would want to enable it.
