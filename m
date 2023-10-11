From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] projecteur: patch udev rule
Date: Wed, 11 Oct 2023 20:51:08 +0000
Message-ID: <260492.c1758518949@nixpkgs.nixlore.dev>
In-Reply-To: <260492@nixpkgs.nixlore.dev>
References: <260492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260492#issuecomment-1758518949
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this PR, the fix was to add this line in my config:

```
services.udev.packages = [ pkgs.projecteur ];
```

So sad that this information was randomly found on discourse...
