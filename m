From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape crashes when I save or open a file
Date: Mon, 29 Jan 2024 00:00:16 +0000
Message-ID: <249616.c1913767854@nixpkgs.nixlore.dev>
In-Reply-To: <249616@nixpkgs.nixlore.dev>
References: <249616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249616#issuecomment-1913767854
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, one more thing I forgot to mention. Could you run use the Inkscape from the same Nixpkgs version (i.e. `$(nix-build '<nixpkgs>' --no-out-link -A inkscape)/bin/inkscape`) before collecting the backtrace. Without it the debug symbols do not match.
