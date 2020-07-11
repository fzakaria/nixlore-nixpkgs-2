From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declaratively configure LXC containers
Date: Sat, 11 Jul 2020 10:41:21 +0000
Message-ID: <91058.c657039620@nixpkgs.nixlore.dev>
In-Reply-To: <91058@nixpkgs.nixlore.dev>
References: <91058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91058#issuecomment-657039620
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd-nspawn supports running not only NixOS containers, and is available on other distros than NixOS too.

I just proposed this, as it's probably used more widely these days for running full systems in separate namespaces. Declarative LXC configuration is still a valid ask, I'm just not sure how many are still using it.
