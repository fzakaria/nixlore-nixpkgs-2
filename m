From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: init at 5.7.10
Date: Mon, 17 Aug 2020 01:20:27 +0000
Message-ID: <94027.c674609373@nixpkgs.nixlore.dev>
In-Reply-To: <94027@nixpkgs.nixlore.dev>
References: <94027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94027#issuecomment-674609373
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the heads up, I didn't actually consider this. I assumed the patches would activate themselves by default and didn't verify. Looks like that is the case though.

The RQ related config flags aren't set but those don't seem to be used anywhere in the source.
