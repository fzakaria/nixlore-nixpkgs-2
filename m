From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: Added option `sandbox` to be able to disable systemd sanboxing
Date: Wed, 19 Aug 2020 14:06:25 +0000
Message-ID: <94756.c676415376@nixpkgs.nixlore.dev>
In-Reply-To: <94756@nixpkgs.nixlore.dev>
References: <94756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94756#issuecomment-676415376
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin Basically this kind of configuration prevents the `app.in` from being generated.

Started another discussion on lxd forums: https://discuss.linuxcontainers.org/t/sandboxed-systemd-service-fails-due-to-cgroups-issue/8650/5
