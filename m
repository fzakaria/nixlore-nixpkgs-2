From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crater: init at 4.2.0
Date: Mon, 07 Nov 2022 20:12:20 +0000
Message-ID: <141822.c1306132731@nixpkgs.nixlore.dev>
In-Reply-To: <141822@nixpkgs.nixlore.dev>
References: <141822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141822#issuecomment-1306132731
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I would avoid Crater. It is not the correct way to manage your taxes, or expenses. It will only lead you to accounting troubles, since it is not modelling accounting correctly. Instead, I started using Hledger which correctly models accounting. In addition to Crater making many mistakes regarding accounting, it also has many software engineering mistakes such as the ones we've already discussed and ran into in this thread. Hledger has a web interface that isn't as pretty, that is available in NixOS already via `services.hledger-web`.
