From: "SBhojani" <SBhojani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option crashes when used to list every option in NixOS
Date: Thu, 17 Aug 2023 10:34:19 +0000
Message-ID: <247255.c1682044145@nixpkgs.nixlore.dev>
In-Reply-To: <247255@nixpkgs.nixlore.dev>
References: <247255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247255#issuecomment-1682044145
X-GitHub-Login: SBhojani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running into the same issue. For me, the last few lines of the output are the following:

```
terminate called after throwing an instance of 'nix::ThrownError'
  what():  The option `virtualisation.vmVariant.services.grafana.settings' is used but not defined.
Aborted (core dumped)
```

Is it tripping up in the same place for you @beepingcities ?
