From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitea v1.17.3: "159 bad syscall" when running systemd pre-exec script
Date: Tue, 21 Feb 2023 12:55:11 +0000
Message-ID: <199234.c1438433876@nixpkgs.nixlore.dev>
In-Reply-To: <199234@nixpkgs.nixlore.dev>
References: <199234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199234#issuecomment-1438433876
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Damn, I had a "gitea.serviceConfig.SystemCallFilter" override in my config file for some reason which was causing this
