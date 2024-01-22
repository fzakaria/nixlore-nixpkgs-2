From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Mon, 22 Jan 2024 23:52:59 +0000
Message-ID: <216245.c1905041872@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1905041872
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SimonBrandner I've also noticed that, and I think it's an issue with OpenCV (or not, I don't know what's going on). Tried running `sudo -E howdy test` and it should show a live feed of the camera, but it doesn't. I have to kill `python` from another terminal window.
