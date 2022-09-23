From: "Occhioverde" <Occhioverde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't execute standalone KDE Connect
Date: Fri, 23 Sep 2022 13:01:44 +0000
Message-ID: <192608.c1256182911@nixpkgs.nixlore.dev>
In-Reply-To: <192608@nixpkgs.nixlore.dev>
References: <192608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192608#issuecomment-1256182911
X-GitHub-Login: Occhioverde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, I just noticed that I missed the Home Manager `services.kdeconnect` module.

I enabled it and opened the 1714-1764 port range for both TCP and UDP and KDE Connect works just fine even if Plasma is not installed.

Sorry for the noise.
