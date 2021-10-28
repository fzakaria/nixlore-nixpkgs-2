From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mosquitto: fix escaping, types, allow multiple listeners
Date: Thu, 28 Oct 2021 02:58:48 +0000
Message-ID: <121888.c953459735@nixpkgs.nixlore.dev>
In-Reply-To: <121888@nixpkgs.nixlore.dev>
References: <121888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121888#issuecomment-953459735
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we think it does. every config option of mosquitto should be available now subject to some minor restrictions (per_listener_settings always true, every listener always has an acl which can be easily defaulted to fully open as `acl = [ "pattern readwrite #" ]`)
