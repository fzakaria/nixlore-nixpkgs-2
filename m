From: "Foosec" <Foosec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest ansible fails to run with "unsupported locale setting"
Date: Mon, 08 Apr 2024 09:24:56 +0000
Message-ID: <223151.c2042276350@nixpkgs.nixlore.dev>
In-Reply-To: <223151@nixpkgs.nixlore.dev>
References: <223151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223151#issuecomment-2042276350
X-GitHub-Login: Foosec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue, reading into this LC_ALL nowadays should typically go unset, maybe ansible should look at different locale settings like LANG instead? As for a temp fix that doesn't mess with other things, just create an alias for ansible that sets LC_ALL before running ansible.
