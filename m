From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysimplegui: init at 4.55.1
Date: Thu, 30 Dec 2021 17:52:33 +0000
Message-ID: <152756.c1003126653@nixpkgs.nixlore.dev>
In-Reply-To: <152756@nixpkgs.nixlore.dev>
References: <152756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152756#issuecomment-1003126653
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks mostly fine to me, just another question.
> 
> There are many variations of `PySimpleGUI`. We eventually may want to support other versions (like the Qt one). So maybe we should call this `PySimpleGUI-tk`? Or since this seems to be the default one, this can be called `PySimpleGUI` and the other ones can be like `PySimpleGUI-qt`.
> 
> BTW, how is this package called in other distros (including its variations)?

They doesn't split each variation in it's own package [1]

And for some reason the importing of the other variations doesn't work here, just the main PySimpleGUI

[1] https://repology.org/project/python:pysimplegui/versions
