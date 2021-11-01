From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zabbixWeb could not connect to a database
Date: Mon, 01 Nov 2021 22:11:01 +0000
Message-ID: <144104.c956723886@nixpkgs.nixlore.dev>
In-Reply-To: <144104@nixpkgs.nixlore.dev>
References: <144104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144104#issuecomment-956723886
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting this. I'll take a look when I get a chance.

If actually you're connecting to localhost (as opposed to using localhost as a simple and reproducible example) I would really suggest using socket authentication which is more secure and doesn't require a password.
