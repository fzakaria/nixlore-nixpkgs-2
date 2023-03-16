From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiotray-ng: migrate to wxGTK32
Date: Thu, 16 Mar 2023 01:47:33 +0000
Message-ID: <221335.c1471153816@nixpkgs.nixlore.dev>
In-Reply-To: <221335@nixpkgs.nixlore.dev>
References: <221335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221335#issuecomment-1471153816
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah ok it worked (got added to my tray) once I did:

```
export LC_ALL=C; unset LANGUAGE
```

Audio still doesn't work but that is common to all the Nix packages I test :)
