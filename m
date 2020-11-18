From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] more gnome updates
Date: Wed, 18 Nov 2020 10:53:00 +0000
Message-ID: <104074.r533323765@nixpkgs.nixlore.dev>
In-Reply-To: <104074@nixpkgs.nixlore.dev>
References: <104074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104074#pullrequestreview-533323765
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reviewed all the changelogs and everything looked fine. I didn't catch any change in a changelog that needed to represent a change in the nix expression. Haven't built anything. I would say merge but there is issues in gnome-calendar that I've noticed that fedora is patching in https://src.fedoraproject.org/rpms/gnome-calendar/c/bc4fe967c1db2e6ae13c520695b02995ef500a04?branch=master etc. (tbh we could pull a patch diff from the release to master :grin: ), and I believe we talked about reverting the mimetypes change in totem.
