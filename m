From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud-client: remove inkscape from runtime closure
Date: Fri, 29 Apr 2022 10:28:01 +0000
Message-ID: <170814.c1113152084@nixpkgs.nixlore.dev>
In-Reply-To: <170814@nixpkgs.nixlore.dev>
References: <170814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170814#issuecomment-1113152084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strictDeps makes sure that packages from nativeBuildInputs and buildInputs are not mixed and we no longer draw inkscape into the wrapper of nextcloud and extra-cmake-modules is a collection of cmake files from KDE which is required for the dolphin plugin. It needed to be moved since with strictDeps it was no longer found by cmake.
