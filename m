From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ddcutil gnome extension hard codes ddcutil path
Date: Mon, 30 Aug 2021 15:31:45 +0000
Message-ID: <136111.c908442262@nixpkgs.nixlore.dev>
In-Reply-To: <136111@nixpkgs.nixlore.dev>
References: <136111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136111#issuecomment-908442262
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For my situation that would work since I have `ddcutil` installed for me to use as well in the terminal. But if we wanted to make it so this would work installed on it's own then yea I think it would require putting `ddcutil` in env if we don't patch it to use the binary directly.
