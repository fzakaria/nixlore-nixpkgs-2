From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't disable services.gnome.gnome-keyring to replace it with home manager services.pass-secret-service
Date: Fri, 18 Nov 2022 15:19:11 +0000
Message-ID: <201766.c1320166015@nixpkgs.nixlore.dev>
In-Reply-To: <201766@nixpkgs.nixlore.dev>
References: <201766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201766#issuecomment-1320166015
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `lib.mkForce` to override the option. I think we did not make the gnome-keyring option just enabled by default because we were not sure if something won’t seriously break without the service.
