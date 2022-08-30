From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: support HA cluster
Date: Tue, 30 Aug 2022 09:18:17 +0000
Message-ID: <182085.c1231396555@nixpkgs.nixlore.dev>
In-Reply-To: <182085@nixpkgs.nixlore.dev>
References: <182085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182085#issuecomment-1231396555
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, also the external DB can be etcd (like normal k8s) or postgresql/mariadb (which is kinda exclusive to k3s).

But I think at least with https://github.com/NixOS/nixpkgs/pull/185231 we can make it easier to use the builtin k3s methods. Other more advanced setups can always be achieved with custom flags.
