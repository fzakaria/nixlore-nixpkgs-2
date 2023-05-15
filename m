From: "Wraul" <Wraul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gdk-ERROR when starting bottles
Date: Mon, 15 May 2023 17:41:04 +0000
Message-ID: <229535.c1548277840@nixpkgs.nixlore.dev>
In-Reply-To: <229535@nixpkgs.nixlore.dev>
References: <229535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229535#issuecomment-1548277840
X-GitHub-Login: Wraul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that this was caused by `services.xserver.displayManager.autoLogin.enable=true`.
Once I disabled that and manually logged in instead, Bottles starts as expected.

Though I don't know why the auto login would break an application like this?
