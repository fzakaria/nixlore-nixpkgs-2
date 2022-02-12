From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.phonenumbers: 8.12.42 -> 8.12.43
Date: Sat, 12 Feb 2022 03:26:57 +0000
Message-ID: <159282.r880815072@nixpkgs.nixlore.dev>
In-Reply-To: <159282@nixpkgs.nixlore.dev>
References: <159282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159282#pullrequestreview-880815072
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/159282

5 packages failed to build:
dvc dvc-with-remotes matrix-synapse matrix-synapse-plugins.matrix-synapse-mjolnir-antispam matrix-synapse-plugins.matrix-synapse-shared-secret-auth

7 packages built:
mautrix-signal python310Packages.flask-security-too python310Packages.phonenumbers python310Packages.python-benedict python39Packages.flask-security-too python39Packages.phonenumbers python39Packages.python-benedict
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
