From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jitsi meet sometimes breaks after switch
Date: Tue, 03 Aug 2021 21:56:51 +0000
Message-ID: <117212.c892192833@nixpkgs.nixlore.dev>
In-Reply-To: <117212@nixpkgs.nixlore.dev>
References: <117212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117212#issuecomment-892192833
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this manifest as "something went wrong" once two people connect?

Yes. `systemctl restart prosody 'ji*'` usually fixes it until the next reboot / switch
