From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-language-server: init at 0.48.1
Date: Wed, 04 Nov 2020 00:13:12 +0000
Message-ID: <102664.r522960943@nixpkgs.nixlore.dev>
In-Reply-To: <102664@nixpkgs.nixlore.dev>
References: <102664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102664#pullrequestreview-522960943
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, overall copying the other expression and the dependency declaration is all good.

Could we make additional changes as improvements?
* gnome-builder support would be cool https://github.com/benwaffle/vala-language-server/blob/master/plugins/gnome-builder/meson.build

It adds the following native dependencies https://github.com/benwaffle/vala-language-server/blob/master/plugins/gnome-builder/meson.build#L7
