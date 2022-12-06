From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security/wrappers: add subfolder
Date: Tue, 06 Dec 2022 12:40:46 +0000
Message-ID: <204768.c1339265321@nixpkgs.nixlore.dev>
In-Reply-To: <204768@nixpkgs.nixlore.dev>
References: <204768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204768#issuecomment-1339265321
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This variant recomended to use alternative password shadowing scheme. Taken from the tcb package installation script:
```
install: install-common
	$(INSTALL) -d -o root -g chkpwd -m 710 $(DESTDIR)$(LIBEXECDIR)/chkpwd
	$(INSTALL) -m 2711 -o root -g shadow $(CHKPWD) \
```
