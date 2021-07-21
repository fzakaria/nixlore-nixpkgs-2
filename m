From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move some qt5 style packages to qt5-packages.nix
Date: Wed, 21 Jul 2021 12:58:03 +0000
Message-ID: <102594.c884168740@nixpkgs.nixlore.dev>
In-Reply-To: <102594@nixpkgs.nixlore.dev>
References: <102594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102594#issuecomment-884168740
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway, as of now on NixOS 21.05 there are no problems with dark theme inheritance by Qt applications.

My suspicion is that there are _less_ qt514 packages on NixOS 21.05 and that's why you don't experience the issues you experienced in the past.

Due to that, I think that now, it'd be appropriate to not add all qt versions of the packages in the `qt5.nix` module, and only qt515 versions of adwaita-qt and qgnomeplatform.
