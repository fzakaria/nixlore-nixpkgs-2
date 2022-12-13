From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem with gnome-keyring after fingerprint auth
Date: Tue, 13 Dec 2022 11:00:31 +0000
Message-ID: <136286.c1348189252@nixpkgs.nixlore.dev>
In-Reply-To: <136286@nixpkgs.nixlore.dev>
References: <136286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136286#issuecomment-1348189252
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hellwolf  Just to check, do you have `services.gnome.gnome-keyring.enable = true;` in your NixOS configuration? Do you use GNOME Shell or something custom? Do you also use fprintd as the reporter?

I do not have access to any fingerprinting hardware so cannot really make sure it works.
