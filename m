From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wineStaging: fix mingwSupport
Date: Wed, 30 Dec 2020 17:06:44 +0000
Message-ID: <107916.c752692472@nixpkgs.nixlore.dev>
In-Reply-To: <107916@nixpkgs.nixlore.dev>
References: <107916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107916#issuecomment-752692472
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm weird, I just tried launching with:
```
WINEPREFIX=/home/kira/Games/wow /nix/store/wa8sp6dqnh63yr50d2dc3qnfcsqw9xx4-wine-wow-5.22-staging/bin/wine '/home/kira/Games/wow/drive_c/Program Files (x86)/World of Warcraft/_retail_/Wow.exe'
```

and I'm getting the same issue. I wonder what Lutris is adding that's causing it to load properly :thinking: .
