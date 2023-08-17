From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] budgie.magpie: init at 0.9.2, replace Mutter with it on Budgie
Date: Thu, 17 Aug 2023 04:07:38 +0000
Message-ID: <249312.c1681580330@nixpkgs.nixlore.dev>
In-Reply-To: <249312@nixpkgs.nixlore.dev>
References: <249312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249312#issuecomment-1681580330
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> budgie-control-center: If the usage here is for schema keys and keyboard shortcuts I wonder if we can use magpie here as well.

Yes.

> budgie-gsettings-overrides: I wonder if that can be just cleaned up, I don't aware of keys we override are from mutter/magpie

I may have thought `org.gnome.desktop.wm.*` came from Mutter, not `gsettings-desktop-schemas` (not sure why the schemas are separate from the main package :shrug:).
