From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox does not take advantage of hardware acceleration even when aviable
Date: Thu, 27 Jan 2022 22:02:27 +0000
Message-ID: <157061.c1023677921@nixpkgs.nixlore.dev>
In-Reply-To: <157061@nixpkgs.nixlore.dev>
References: <157061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157061#issuecomment-1023677921
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which firefox version are you using? What display server are you using? Try to confirm that things work with `firefox-bin`, the official Mozilla build.

I have a vague idea in my mind that hwdec does not work on Wayland currently.
