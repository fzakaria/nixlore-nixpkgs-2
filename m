From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pgadmin4: init
Date: Wed, 23 Feb 2022 15:47:01 +0000
Message-ID: <161521.r891271702@nixpkgs.nixlore.dev>
In-Reply-To: <161521@nixpkgs.nixlore.dev>
References: <161521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161521#pullrequestreview-891271702
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the writeup of the module!
I added some comments and would suggest you add options for the state dir and log dir. Possibly you should consider adding an option to use Desktop Mode (which would enable the user to use initial passwords and emails), although I'd personally prefer to only support Server Edition.
