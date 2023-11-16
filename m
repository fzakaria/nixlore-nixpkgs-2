From: "theAkito" <theAkito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker bypasses NixOS firewall exposing ports on the external interface
Date: Thu, 16 Nov 2023 14:10:53 +0000
Message-ID: <111852.c1814507685@nixpkgs.nixlore.dev>
In-Reply-To: <111852@nixpkgs.nixlore.dev>
References: <111852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111852#issuecomment-1814507685
X-GitHub-Login: theAkito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me, it worked using `0.0.0.0:8080:8080`. It also allowed me to use NGINX outside Docker on port 80.

`0.0.0.0` means, everything is allowed, from anywhere.

The real Docker centric workaround for this is to use `127.0.0.1:8080:8080` as mentioned in the previous comment.
