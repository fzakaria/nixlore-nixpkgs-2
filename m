From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM missing icons
Date: Thu, 05 May 2022 20:39:54 +0000
Message-ID: <171692.c1119025158@nixpkgs.nixlore.dev>
In-Reply-To: <171692@nixpkgs.nixlore.dev>
References: <171692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171692#issuecomment-1119025158
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably add adwaita-icon-theme to gdm. Likely in the module like we did for the a11y icon https://github.com/NixOS/nixpkgs/commit/87d18174d317e78fdfd9ab1fd35b685deb812aa8. Maybe a wrapper in gnome-shell or gdm would be a better place but I am currently not sure which is more appropriate.
