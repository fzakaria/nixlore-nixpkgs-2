From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashprint: init at 5.6.1
Date: Wed, 23 Aug 2023 14:25:48 +0000
Message-ID: <241474.c1690064624@nixpkgs.nixlore.dev>
In-Reply-To: <241474@nixpkgs.nixlore.dev>
References: <241474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241474#issuecomment-1690064624
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe it would be better to use the `makeWrapper` version I proposed in the review, as that would also work when running from the terminal.

Since wrapQtAppsHook already wraps it, I just put it into it's arguments.
