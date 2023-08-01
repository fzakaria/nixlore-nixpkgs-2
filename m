From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative user profile pictures
Date: Tue, 01 Aug 2023 21:45:37 +0000
Message-ID: <163080.c1661142853@nixpkgs.nixlore.dev>
In-Reply-To: <163080@nixpkgs.nixlore.dev>
References: <163080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163080#issuecomment-1661142853
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's interesting that the Arch Wiki recommends this as one of the options:

> Alternatively, create the image file as /home/username/.face and skip the next step if the defaults already point to the user home directory path

Of course, this won't work since the home directory won't be readable. Does it expect the user to `chmod 755` their home directory, or is there something I'm missing here?
