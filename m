From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spice-client-glib-usb-helper: Error setting facl: Operation not permitted
Date: Wed, 26 Jan 2022 15:04:50 +0000
Message-ID: <103981.c1022284510@nixpkgs.nixlore.dev>
In-Reply-To: <103981@nixpkgs.nixlore.dev>
References: <103981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103981#issuecomment-1022284510
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might have actually switched to capabilities too soon. The MR implementing them has only been merged in 0.39, see https://github.com/NixOS/nixpkgs/pull/152044.
