From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Switch default openFirewall to false for NixOS services
Date: Sun, 04 Dec 2022 13:21:21 +0000
Message-ID: <204472.c1336410453@nixpkgs.nixlore.dev>
In-Reply-To: <204472@nixpkgs.nixlore.dev>
References: <204472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204472#issuecomment-1336410453
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're going to do both approaches it might make sense to use `system.stateVersion` and set a `default` value for new versions of NixOS to avoid forcing new users to choose.

Sounds good.
