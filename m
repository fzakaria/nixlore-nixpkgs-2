From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace issues
Date: Sun, 21 Jun 2020 23:03:40 +0000
Message-ID: <89806.c647192903@nixpkgs.nixlore.dev>
In-Reply-To: <89806@nixpkgs.nixlore.dev>
References: <89806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89806#issuecomment-647192903
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah. I mean I set up the store beforehand with storebrowse, but after it's set up I just start selfservice and it (potentially after asking me for credentials) just outputs the assert error and then spins there forever.

Hmm, that means that there's now window asking for your credentials? Did Citrix ask to accept the EULA on the startup (should happen whenver `~/.ICAClient` is removed)? Which desktop env are you on?

While you're at it, you could try to check with WireShark whether there's some citrix-related traffic and check `dmesg` and `journald` for suspicious things.

Btw, just in case, do you need some special certs to access the netscaler gateway in the browser?
