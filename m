From: "AtkinsChang" <AtkinsChang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minikube: kvm2 plugin fails due to shared library issue
Date: Tue, 27 Apr 2021 02:04:01 +0000
Message-ID: <115878.c827256649@nixpkgs.nixlore.dev>
In-Reply-To: <115878@nixpkgs.nixlore.dev>
References: <115878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115878#issuecomment-827256649
X-GitHub-Login: AtkinsChang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should install `pkgs.docker-machine-kvm2`, minikube will use system binary instead of download it.
