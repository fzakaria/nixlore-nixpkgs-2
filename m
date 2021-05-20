From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mosquitto: fix escaping, types, allow multiple listeners
Date: Thu, 20 May 2021 21:31:22 +0000
Message-ID: <121888.c845491242@nixpkgs.nixlore.dev>
In-Reply-To: <121888@nixpkgs.nixlore.dev>
References: <121888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121888#issuecomment-845491242
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

took a good long look at rewriting the module. due to deficiencies in the mosquitto config parser we'd have to do *a lot* of validation in the module, requiring an option definition for almost every option mosquitto has. if that sounds like a good idea we can do that, but honestly we'd rather not.
