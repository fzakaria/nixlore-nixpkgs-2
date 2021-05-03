From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoclue2: do not start geoclue agent for system users
Date: Mon, 03 May 2021 16:38:28 +0000
Message-ID: <117439.c831383067@nixpkgs.nixlore.dev>
In-Reply-To: <117439@nixpkgs.nixlore.dev>
References: <117439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117439#issuecomment-831383067
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The localtime module currently runs as a system user, and this change (AFAICT) is causing it to crashloop for me. Could you help me understand why disabling Geoclue for system users is incorrect in the general case? I'm not familiar with it at all! :sweat_smile:
