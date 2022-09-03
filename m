From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Switch to lucid as the default toolkit
Date: Sat, 03 Sep 2022 08:55:36 +0000
Message-ID: <189543.c1236078452@nixpkgs.nixlore.dev>
In-Reply-To: <189543@nixpkgs.nixlore.dev>
References: <189543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189543#issuecomment-1236078452
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not against this change, as I experience emacs crashes with the Gtk toolkit from time to time. However, I've a few minor points to consider:
- I agree that the fonts are ugly. For some reason, the Nix package has them way uglier than the Debian package. In Nix, labels in menu sometimes overlap. See the screenshots below:
   -  Nixpkgs:
     ![image](https://user-images.githubusercontent.com/140542/188263376-7d006939-e89c-4cc3-b3eb-e56e8c6d8aaa.png)
   - Debian
     ![image](https://user-images.githubusercontent.com/140542/188263404-7ddd1f6f-0205-4e63-8d5d-8278f3102710.png)
   I've not investigated the reason. Maybe somebody would know. If not, I can try looking at it.
- Also note that the version from this PR has an ugly scroll bar. In my config, I'm building Lucid Emacs with `Xaw3d = pkgs.xorg.libXaw3d`, which makes the scroll bars look like in Debian. This could be made the default.
