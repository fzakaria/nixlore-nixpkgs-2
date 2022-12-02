From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minio: declarative creation of buckets/groups/policies/users (#89559)
Date: Fri, 02 Dec 2022 07:27:53 +0000
Message-ID: <164235.c1334855270@nixpkgs.nixlore.dev>
In-Reply-To: <164235@nixpkgs.nixlore.dev>
References: <164235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164235#issuecomment-1334855270
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question regarding this meta-discussion about state: Where does "configuration" end and "state" start? I'm having trouble pinpointing the difference between a S3 bucket that is declaratively configured to "be there" as part of a setup and something like  e.g. a virtual host in nginx, which is considered part of the configuration. 

Staying with minio as an example, would you consider a policy to be state or configuration? It could be defined in a [json configuration document](https://min.io/docs/minio/linux/administration/identity-access-management/policy-based-access-control.html#policy-document-structure) and generated from nix code. While I haven't seen a way to do this for buckets, where is the difference?
