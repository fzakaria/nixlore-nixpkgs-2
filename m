From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.6.12 -> 2.0.7
Date: Sun, 21 Mar 2021 06:46:20 +0000
Message-ID: <112672.c803522060@nixpkgs.nixlore.dev>
In-Reply-To: <112672@nixpkgs.nixlore.dev>
References: <112672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112672#issuecomment-803522060
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our NixOS module is not really affected by the change of mosquitto to be non-anonymous by default because this has been the case already. We need to write a changelog that certificates have to be readable by the mosquitto user now, which was not the case before.
