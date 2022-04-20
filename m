From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Wed, 20 Apr 2022 01:10:04 +0000
Message-ID: <169296.c1103321907@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1103321907
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Haven't checked if this affects current Qt5 ~qtbase~ Qt packages in general as well, but during some moc-related steps of the build it seems to ignore the `--cores` value? I tried building with `--cores 12`, it did not care about the limit sweat_smile.

Maybe related to the default of using gnumake instead of ninja? According to qt, using ninja is likely to be the only supported way.
