From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: gnomeExtensions.extension-list - GLib.FileError
Date: Tue, 18 Jul 2023 20:39:57 +0000
Message-ID: <228504.c1640962589@nixpkgs.nixlore.dev>
In-Reply-To: <228504@nixpkgs.nixlore.dev>
References: <228504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228504#issuecomment-1640962589
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gnome extensions are pretty volatile in nature, and I don't know of anybody who is doing the work of maintaining them on stable releases. I personally recommend you to simply overlay the `gnomeExtensions` attribute in your configuration with an unstable channel.
