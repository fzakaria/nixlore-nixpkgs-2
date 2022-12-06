From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-dock: use postInstall instead of fixupPhase
Date: Tue, 06 Dec 2022 20:47:12 +0000
Message-ID: <204842.c1339986444@nixpkgs.nixlore.dev>
In-Reply-To: <204842@nixpkgs.nixlore.dev>
References: <204842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204842#issuecomment-1339986444
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even after this change, it still doesn't seem to work on Wayland, though it no longer crashes...

latte-dock seems to be broken on Nvidia Wayland, including on other distros. With software rendering it works fine.
