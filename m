From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyrsa: use OpenSSL 1.1.x instead of 3.x
Date: Wed, 15 Mar 2023 23:39:09 +0000
Message-ID: <221333.c1470983967@nixpkgs.nixlore.dev>
In-Reply-To: <221333@nixpkgs.nixlore.dev>
References: <221333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221333#issuecomment-1470983967
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

22.11 had openssl 3 from the start, right? so if it's broken now it would've been broken the entire time, and in that case updating to the newest version is probably preferable. if it basically worked but misbehaved slightly we'd rather pin openssl to 1.1
