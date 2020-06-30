From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.searx.enable throws a werkzeug.contrib error in unstable
Date: Tue, 30 Jun 2020 22:17:28 +0000
Message-ID: <91739.c652075625@nixpkgs.nixlore.dev>
In-Reply-To: <91739@nixpkgs.nixlore.dev>
References: <91739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91739#issuecomment-652075625
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem here, moreover (even if not related) I noticed that the module simply starts `searx-run`, which means that the builtin python web server is used, which is recommended only for debug purposes.
Maybe this is not the correct place to talk about this, I could open an issue but I don't think to personally have the skills to fix it.
