From: "jdnixx" <jdnixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Plasma 5.20
Date: Fri, 04 Dec 2020 19:24:03 +0000
Message-ID: <104810.c738971156@nixpkgs.nixlore.dev>
In-Reply-To: <104810@nixpkgs.nixlore.dev>
References: <104810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104810#issuecomment-738971156
X-GitHub-Login: jdnixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eliasp just curious, how did you override your local system modules to get that to work? I was trying last night, but still pretty dumb when it comes to nix's workings. Do you just have to create overrides(/overlays?) for these like 8 packages, and it should work? Or do you have to do something more complicated within `services.xserver.desktopManager.plasma5...`
![image](https://user-images.githubusercontent.com/24235975/101205915-552ecc00-363c-11eb-88d4-0b0e0a8bfe10.png)
