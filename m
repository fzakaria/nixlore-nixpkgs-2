From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LibreWolf can't install addons from Mozilla if ResistFingerprinting is disabled
Date: Sun, 12 Nov 2023 23:55:59 +0000
Message-ID: <260488.c1807287572@nixpkgs.nixlore.dev>
In-Reply-To: <260488@nixpkgs.nixlore.dev>
References: <260488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260488#issuecomment-1807287572
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that this is a problem. I don't know what's causing it.

To work around this, you can set `general.useragent.compatMode.firefox` to true in `about:config`
