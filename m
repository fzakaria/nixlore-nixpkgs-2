From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Wed, 20 Apr 2022 09:06:59 +0000
Message-ID: <169296.c1103665513@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1103665513
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe related to the default of using gnumake instead of ninja? According to qt, using ninja is likely to be the only supported way.

This was on a ninja build, though I think it also happened on the other Qt components. Check the htop on the right side: `ninja -j12 -l12`
