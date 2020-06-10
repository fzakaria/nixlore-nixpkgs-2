From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamster: init at 3.0.2
Date: Wed, 10 Jun 2020 14:04:59 +0000
Message-ID: <90051.c642032886@nixpkgs.nixlore.dev>
In-Reply-To: <90051@nixpkgs.nixlore.dev>
References: <90051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90051#issuecomment-642032886
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$> ls /nix/store/5v1zvr531ndsd960g5iplb8g5ym7hxri-hamster-time-tracker-3.0.2/bin -A
hamster  .hamster-wrapped  ..hamster-wrapped-wrapped
```

`..hamster-wrapped-wrapped` is an interesting name, but I guess it's up to the wrappers and not the individual package to do this saner when wrappers are combined with each other. :upside_down_face:
