From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysimplegui: init at 4.55.1
Date: Thu, 30 Dec 2021 17:56:55 +0000
Message-ID: <152756.c1003128113@nixpkgs.nixlore.dev>
In-Reply-To: <152756@nixpkgs.nixlore.dev>
References: <152756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152756#issuecomment-1003128113
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They doesn't split each variation in it's own package [1]

And this: https://pypi.org/project/PySimpleGUIQt/ ?

> And for some reason the importing of the other variations doesn't work here, just the main PySimpleGUI

Isn't it because it is lacking PySide or PyQt (for the Qt side)?
