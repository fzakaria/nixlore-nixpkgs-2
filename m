From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: implement PEP 668
Date: Mon, 01 May 2023 07:02:19 +0000
Message-ID: <229166.r1407402724@nixpkgs.nixlore.dev>
In-Reply-To: <229166@nixpkgs.nixlore.dev>
References: <229166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229166#pullrequestreview-1407402724
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for looking into this. We should definitely have this file, however, I do not agree with the contents of the message.

Installing *libraries* directly like that is an unsupported workflow because when you install multiple they cannot see each other. This is also on purpose and essentially follows what we do with native libraries.

Same goes for virtual env. Yes, it went into the manual, many people like to work this way, but our expressions were never designed for it.

I'd much rather we refer to the Nixpkgs manual and don't describe anything here. It also avoids rebuilds if we do want to change the text.

[Origin thread on the topic](https://discuss.python.org/t/pep-668-marking-python-base-environments-as-externally-managed/10302/30?u=fridh).
