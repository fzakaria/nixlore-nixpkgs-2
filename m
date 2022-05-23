From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow setting `gnome-keyring` components
Date: Mon, 23 May 2022 15:07:22 +0000
Message-ID: <166887.c1134795455@nixpkgs.nixlore.dev>
In-Reply-To: <166887@nixpkgs.nixlore.dev>
References: <166887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166887#issuecomment-1134795455
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not started by systemd service but rather a convoluted combination of PAM module and autostart files. Upstream is working on splitting the modules to separate daemons controlled by systemd, see https://github.com/NixOS/nixpkgs/issues/140824 but it is not there yet.
