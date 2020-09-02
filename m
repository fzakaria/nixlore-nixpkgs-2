From: "fabianhauser" <fabianhauser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-horizon-client: init at 2006
Date: Wed, 02 Sep 2020 16:24:12 +0000
Message-ID: <96849.c685847899@nixpkgs.nixlore.dev>
In-Reply-To: <96849@nixpkgs.nixlore.dev>
References: <96849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96849#issuecomment-685847899
X-GitHub-Login: fabianhauser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked and the behaviour that vmware-view exits is intended - after successful login, the browser redirects to the url `vmware-view://vdi.rj.ost.ch/?useExisting=false&SAMLart=some-private-token-which-i-removed-here`, which opens `vmware-view` on Ubuntu. I suppose this url should be registered with xdg somehow?
