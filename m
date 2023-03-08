From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexttrace: init at 1.1.3
Date: Wed, 08 Mar 2023 03:00:37 +0000
Message-ID: <218771.c1459240559@nixpkgs.nixlore.dev>
In-Reply-To: <218771@nixpkgs.nixlore.dev>
References: <218771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218771#issuecomment-1459240559
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{
  meta = with lib; {
    description = "An open source visual route tracking CLI tool";
    homepage = "https://mtr.moe/";
    license = licenses.gpl3Only;
    maintainers = with maintainers; [ sharzy ];
  };
}
```

is the missing `platforms =` intended, or should I add `platforms = platforms.unix`?
