From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxStable: 1.20.1 -> 1.20.2
Date: Tue, 16 Nov 2021 22:11:52 +0000
Message-ID: <146268.c970724734@nixpkgs.nixlore.dev>
In-Reply-To: <146268@nixpkgs.nixlore.dev>
References: <146268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146268#issuecomment-970724734
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't backport that though. This PR is hopefully automatically backport-able, right now.

Also I'm not sure if we want that for `nginxStable` already. We have `openssl_3_0` for `nginxMainline` already.
