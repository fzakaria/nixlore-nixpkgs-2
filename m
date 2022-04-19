From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Tue, 19 Apr 2022 15:14:06 +0000
Message-ID: <169296.c1102776185@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1102776185
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~And, we have to find a better place for the plugin and qml files, currently they reside in `$out/plugin` and `$out/qml`.~~
Moved them to `$out/lib/qt6/plugin` and `$out/lib/qt6/qml`
