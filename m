From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.networkd.privacy test broken by systemd 247 upgrade
Date: Wed, 16 Dec 2020 20:48:31 +0000
Message-ID: <106858.c746991915@nixpkgs.nixlore.dev>
In-Reply-To: <106858@nixpkgs.nixlore.dev>
References: <106858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106858#issuecomment-746991915
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "Fix" does work it around, by setting `IPv6PrivacyExtensions=true/prefer-public/false`, in addition to setting the values in sysctl.

This is still an upstream issue, I opened https://github.com/systemd/systemd/issues/18003 there.
