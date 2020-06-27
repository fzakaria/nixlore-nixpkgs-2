From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] searx: allow running on priviledged ports.
Date: Sat, 27 Jun 2020 21:22:00 +0000
Message-ID: <91587.c650630774@nixpkgs.nixlore.dev>
In-Reply-To: <91587@nixpkgs.nixlore.dev>
References: <91587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91587#issuecomment-650630774
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run searx and my setup is based on nginx as a reverse proxy. The nginx module integrates ACME via the option `services.nginx.virtualHosts.<name>.enableACME`. You could implement ACME support in searx without httpd or nginx but it's not probably worth it. Also I don't trust the searx internal webserver enough to expose it without a proxy.
