From: "devinrsmith" <devinrsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minikube: kvm2 plugin fails due to shared library issue
Date: Fri, 27 Dec 2024 00:01:05 +0000
Message-ID: <115878.c2563179672@nixpkgs.nixlore.dev>
In-Reply-To: <115878@nixpkgs.nixlore.dev>
References: <115878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115878#issuecomment-2563179672
X-GitHub-Login: devinrsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kubernetes/minikube/issues/6023 suggests deleting the file; it may be an issue only because I first installed minikube, tried to start a kvm, and then installed `pkgs.docker-machine-kvm2`.
