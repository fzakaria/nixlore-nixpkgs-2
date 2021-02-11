From: "brcha" <brcha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meta issue for zoom-us
Date: Thu, 11 Feb 2021 17:21:59 +0000
Message-ID: <107495.c777656729@nixpkgs.nixlore.dev>
In-Reply-To: <107495@nixpkgs.nixlore.dev>
References: <107495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107495#issuecomment-777656729
X-GitHub-Login: brcha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system (under KDE, NixOS 20.09) zoom doesn't show the main window at all. But, it works in --pure shell, and I managed to make it work by unsetting QML2_IMPORT_PATH. Perhaps unsetting that in the wrapper would fix zoom.
