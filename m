From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nix-serve:_cannot_determine_user=E2=80=99s_home_directory?=
Date: Fri, 04 Feb 2022 07:32:00 +0000
Message-ID: <154260.c1029725000@nixpkgs.nixlore.dev>
In-Reply-To: <154260@nixpkgs.nixlore.dev>
References: <154260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154260#issuecomment-1029725000
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround was:

```
% chown nix-serve server-private-key.pem
% systemctl restart nix-serve
```

But how does this happen?
