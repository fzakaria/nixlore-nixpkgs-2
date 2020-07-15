From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudio-dlna is broken
Date: Wed, 15 Jul 2020 16:06:44 +0000
Message-ID: <93157.c658854081@nixpkgs.nixlore.dev>
In-Reply-To: <93157@nixpkgs.nixlore.dev>
References: <93157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93157#issuecomment-658854081
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add setuptools to propagatedBuildInputs, that is the fix. Should also be backported to 20.03 if needed.
