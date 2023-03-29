From: "FineFindus" <FineFindus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eyedropper: 0.5.1 -> 0.6.0
Date: Wed, 29 Mar 2023 19:19:49 +0000
Message-ID: <218134.c1489170609@nixpkgs.nixlore.dev>
In-Reply-To: <218134@nixpkgs.nixlore.dev>
References: <218134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218134#issuecomment-1489170609
X-GitHub-Login: FineFindus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Developer of the app here (thanks for packaging the app), yes, most likely indicates an issue with the `org.freedesktop.portal.FileChooser` portal. The app still uses the [GTK FileChooserNative Dialog](https://docs.gtk.org/gtk4/class.FileChooserNative.html), which uses the portal underneath.

Also, the currently listed description is out of date, it changed to `Pick and format colors` with the 0.6.0 release to be more inline with the GNOME guidelines.
