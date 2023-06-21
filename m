From: "mobsenpai" <mobsenpai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox gets wrong timezone on NixOS
Date: Wed, 21 Jun 2023 17:14:37 +0000
Message-ID: <238025.c1601270140@nixpkgs.nixlore.dev>
In-Reply-To: <238025@nixpkgs.nixlore.dev>
References: <238025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238025#issuecomment-1601270140
X-GitHub-Login: mobsenpai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set the `TZ = "${config.time.timeZone}";` environment variable
