From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana: 8.1.6 -> 8.2.3, fix CVE-2021-41174, enable `buildGo117Module`
Date: Mon, 08 Nov 2021 23:44:14 +0000
Message-ID: <144588.c963677337@nixpkgs.nixlore.dev>
In-Reply-To: <144588@nixpkgs.nixlore.dev>
References: <144588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144588#issuecomment-963677337
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given what we know now, enabling `buildGo117`Module` - without making it the default - should be OK. Also, I stumble upon more and more stuff that actually needs Go 1.17, so I'll merge it in ~48 hours unless there are any objections.

cc @Mic92 @zowoq @kalbasit
