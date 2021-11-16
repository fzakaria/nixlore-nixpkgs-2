From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create a graphical configuration module which is enabled when wayland and or xserver is enabled
Date: Tue, 16 Nov 2021 21:12:06 +0000
Message-ID: <139984.c970682712@nixpkgs.nixlore.dev>
In-Reply-To: <139984@nixpkgs.nixlore.dev>
References: <139984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139984#issuecomment-970682712
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if we need a new top-level module, rather than just using `services` as suggested in https://github.com/NixOS/nixpkgs/issues/102542. Also _session_ evokes to me the user session after logging in. But agree that leaving `services.xserver` is desirable.
