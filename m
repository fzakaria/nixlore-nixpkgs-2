From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't get Zink working
Date: Tue, 01 Nov 2022 07:45:24 +0000
Message-ID: <187791.c1298155275@nixpkgs.nixlore.dev>
In-Reply-To: <187791@nixpkgs.nixlore.dev>
References: <187791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187791#issuecomment-1298155275
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the version of mesa you're overriding in stable have it as an input yet? You probably need to add pkgs.glslang to nativeBuildInputs in your override.

So I've sorted that out but my issue is that, of all things, `libsecret` is failing to build with a zink enabled mesa. 

https://gitea.krutonium.ca/Krutonium/My_Unified_NixOS_Config/src/branch/main/desktops/gnome.nix#L6-L28

Edit: It would seem using the unstable version of libsecret may have solved this.
