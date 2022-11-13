From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb2: 2.4.0 -> 2.5.1
Date: Sun, 13 Nov 2022 22:52:58 +0000
Message-ID: <201086.c1312843316@nixpkgs.nixlore.dev>
In-Reply-To: <201086@nixpkgs.nixlore.dev>
References: <201086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201086#issuecomment-1312843316
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao you might be interested in this. I noticed as well that the service module includes a specific influxdb user, that might not be required. I don't know yet the backup strategy, but appart from that, dynamicUser should be enough.
