From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libadwaita: 1.0.0.alpha.3 -> 1.0.0.alpha.4
Date: Thu, 23 Dec 2021 01:22:08 +0000
Message-ID: <151757.c999975823@nixpkgs.nixlore.dev>
In-Reply-To: <151757@nixpkgs.nixlore.dev>
References: <151757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151757#issuecomment-999975823
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

khronos and notejot looks good to me (note that libadwaita 1.0.0.beta.1 [will break notejot 3.2.0](https://github.com/NixOS/nixpkgs/pull/141834#issuecomment-992104709)).

I guess the latest git version of authenticator hasn't support latest libadwaita yet for example [`AdwEnumValueObject` has been renamed to `AdwEnumListItem`](https://gitlab.gnome.org/GNOME/libadwaita/-/blob/a2851a2386b4dad9013d18d8317881f042dd9849/NEWS#L228) in 1.0.0.alpha.3 but authenticator [hasn't reflected this change](https://gitlab.gnome.org/World/Authenticator/-/blob/dc773cdaaa0bc9d14f0c39d6f35ebb5b1323f4d1/data/resources/ui/provider_page.ui#L166).
