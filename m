From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: nextcloud-setup.service fails to enable enabled apps
Date: Tue, 03 May 2022 10:54:16 +0000
Message-ID: <170720.c1115968055@nixpkgs.nixlore.dev>
In-Reply-To: <170720@nixpkgs.nixlore.dev>
References: <170720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170720#issuecomment-1115968055
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

agreed, the root cause for this issue were some masked `App "Xxx" cannot be installed because it is not compatible with this version of the server.` log lines. not sure if there is a great way to improve things, since this is definitely a reading comprehension issue, thus I will go ahead and close this.
