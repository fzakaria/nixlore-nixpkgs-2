From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin 10.5.5 -> 10.6.0
Date: Mon, 03 Aug 2020 16:03:10 +0000
Message-ID: <93654.c668104888@nixpkgs.nixlore.dev>
In-Reply-To: <93654@nixpkgs.nixlore.dev>
References: <93654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93654#issuecomment-668104888
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mean defaulting the `package` option to the old version, and letting the user override that?

I'm personally more fond of the "default to the old one only if `stateVersion < 20.03`" solution: it makes new installations much simpler/cleaner, and there is very little chance of someone wanting to rollback or having db corruption issues if the user didn't have a jellyfin service <= 10.5.x

But if you feel I'm missing something, feel free to tell!
