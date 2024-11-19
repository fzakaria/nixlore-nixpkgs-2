From: "noizu" <noizu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes etcd does not start correctly
Date: Tue, 19 Nov 2024 07:30:49 +0000
Message-ID: <124037.c2484892577@nixpkgs.nixlore.dev>
In-Reply-To: <124037@nixpkgs.nixlore.dev>
References: <124037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124037#issuecomment-2484892577
X-GitHub-Login: noizu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Declaring the kubernetes group and adding my user to it resolved the pem generation issue for me. 

users.users.keith.extraGroups = ["docker" "kubernetes"];
