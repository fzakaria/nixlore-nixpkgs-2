From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add gnome41Extensions
Date: Wed, 20 Oct 2021 10:52:59 +0000
Message-ID: <142215.c947551556@nixpkgs.nixlore.dev>
In-Reply-To: <142215@nixpkgs.nixlore.dev>
References: <142215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142215#issuecomment-947551556
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think this would work, because in the metadata.json you have supported versions and if it is not met GNOME will never load the extension.

I asked upstream "Can I install extensions that don't declare to support GNOME 41 yet on GNOME 41?" and they told me "Sure, there is a gsettings key at `/org/gnome/shell/disable-extension-version-validation`".

----

Code looks really good so far, but I'd like to see it tested some more before merging.
