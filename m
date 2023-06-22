From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lemmy
Date: Thu, 22 Jun 2023 22:19:46 +0000
Message-ID: <101777.c1603384531@nixpkgs.nixlore.dev>
In-Reply-To: <101777@nixpkgs.nixlore.dev>
References: <101777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101777#issuecomment-1603384531
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be acceptable to setup an `ExecStartPre` script which reads the configuration from the store and merges it with a secret part stored elsewhere before starting the service, like [`services.nextcloud.secretFile`](https://search.nixos.org/options?channel=23.05&show=services.nextcloud.secretFile&from=0&size=50&sort=relevance&type=packages&query=nextcloud.secret)?
I would be willing to implement either solutions.
