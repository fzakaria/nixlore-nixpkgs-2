From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: non-invasive fix for permanent disconnects on unstable network (e.g. laptops) from dyndns endpoints
Date: Thu, 12 May 2022 08:40:37 +0000
Message-ID: <140890.c1124697150@nixpkgs.nixlore.dev>
In-Reply-To: <140890@nixpkgs.nixlore.dev>
References: <140890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140890#issuecomment-1124697150
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also wrt/ https://github.com/NixOS/nixpkgs/issues/63869#issuecomment-582361116 This means that the restart of the unit is to handle the DNS not available case (e.g. because of lack of connection) and other transient failure are still handled by wg itself
