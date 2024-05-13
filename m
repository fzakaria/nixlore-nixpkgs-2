From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Mon, 13 May 2024 02:25:28 +0000
Message-ID: <212328.c2106521914@nixpkgs.nixlore.dev>
In-Reply-To: <212328@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#issuecomment-2106521914
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started revamping this PR now that I've invested myself in Flutter again. I've made it to where the engine is a part of `flutter.engine`. Probably in the future, I'll make it so there's a single derivation per engine runtime mode and have them join together. Currently, the goal is to work on getting the engine to build and work with the Flutter tool.
