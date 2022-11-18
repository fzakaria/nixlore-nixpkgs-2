From: "svobot" <svobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No PDF thumbnails in nautilus
Date: Fri, 18 Nov 2022 21:50:50 +0000
Message-ID: <200714.c1320566152@nixpkgs.nixlore.dev>
In-Reply-To: <200714@nixpkgs.nixlore.dev>
References: <200714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200714#issuecomment-1320566152
X-GitHub-Login: svobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I seem to have fixed it by using the NixOS option `programs.evince.enable`, instead of having `pkgs.gnome.evince` in `home.packages`. I'm not clear on how these two approaches differ in relation to the information you outlined, but I'm grateful for the explanation.

If I understand correctly, using `programs.evince.enable` adds the package to `environment.systemPackages`, `services.dbus.packages`, and `systemd.packages`. So perhaps the setup you outline is a consequence of inclusion in one of these lists?
