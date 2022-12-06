From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minio: declarative creation of buckets/groups/policies/users (#89559)
Date: Tue, 06 Dec 2022 11:00:24 +0000
Message-ID: <164235.c1339146522@nixpkgs.nixlore.dev>
In-Reply-To: <164235@nixpkgs.nixlore.dev>
References: <164235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164235#issuecomment-1339146522
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the purpose of this conversation let's ask a simple questions for each scenario: Can your S3 bucket or virtual host ever deviate from what is described in `nix`?

The virtual host can not. The S3 bucket (currently) can. But that is exactly what I'm trying to change: I would like the buckets to be in an inmutable, declared state. Of course the *content* should be mutable, but the bucket itself should not.
