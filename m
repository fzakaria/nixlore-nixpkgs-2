From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helmfile: Stop prefixing PATH with kubernetes-helm
Date: Sat, 06 Nov 2021 17:05:22 +0000
Message-ID: <144863.c962480397@nixpkgs.nixlore.dev>
In-Reply-To: <144863@nixpkgs.nixlore.dev>
References: <144863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144863#issuecomment-962480397
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree. The current implementation feels wrong, `helmfile` should not wrap `kubernetes-helm`, this makes helm plugins useless.
