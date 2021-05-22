From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: protect created files
Date: Sat, 22 May 2021 17:17:22 +0000
Message-ID: <123941.c846438159@nixpkgs.nixlore.dev>
In-Reply-To: <123941@nixpkgs.nixlore.dev>
References: <123941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123941#issuecomment-846438159
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deploying this to an existing `matrix-synapse` causes the following error:

```
May 22 17:16:31 matrix matrix-synapse-pre-start[5446]: chmod: changing permissions of '/var/lib/matrix-synapse/homeserver.signing.key': Operation not permitted
```
