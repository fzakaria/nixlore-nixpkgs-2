From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.gnome.gnome-keyring.enable = true; needs dconf as well
Date: Tue, 20 Dec 2022 16:18:56 +0000
Message-ID: <161224.c1359658789@nixpkgs.nixlore.dev>
In-Reply-To: <161224@nixpkgs.nixlore.dev>
References: <161224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161224#issuecomment-1359658789
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, I do not see any mention of GSettings in GNOME Keyring or libsecret. Though the former contains `org.gnome.crypto.cache`, it does not appear to be used.

GCr contained schemas before 4.0, which are used by Seahorse.
