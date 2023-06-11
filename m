From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: Discord with OpenASAR fails to show title bar
Date: Sun, 11 Jun 2023 00:42:41 +0000
Message-ID: <237129.c1585882545@nixpkgs.nixlore.dev>
In-Reply-To: <237129@nixpkgs.nixlore.dev>
References: <237129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237129#issuecomment-1585882545
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is... very strange. This feels more like a compositor-side issue, since I don't think Discord itself handles the title bar under Wayland(?).

Can you confirm that it properly has the title bar when OpenASAR is disabled?
