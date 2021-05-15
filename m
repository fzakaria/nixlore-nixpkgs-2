From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mosquitto: fix escaping, types, allow multiple listeners
Date: Sat, 15 May 2021 15:06:19 +0000
Message-ID: <121888.c841677067@nixpkgs.nixlore.dev>
In-Reply-To: <121888@nixpkgs.nixlore.dev>
References: <121888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121888#issuecomment-841677067
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe the module would benefit from being rewritten completely? there's a lot it currently cannot do (like enabling client cert authentication on only one listener), and the password file generation is pretty wonky one way or other. we don't really validate the config either, even though we could.
