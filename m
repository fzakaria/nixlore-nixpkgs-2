From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 1.16.1 -> 1.16.3, python3Packages.tika-client: 0.1.0 -> 0.1.1
Date: Thu, 22 Jun 2023 18:47:48 +0000
Message-ID: <239239.r1493812056@nixpkgs.nixlore.dev>
In-Reply-To: <239239@nixpkgs.nixlore.dev>
References: <239239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239239#pullrequestreview-1493812056
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about also running the new frontend tests added in 1.16.2?

The following in fronted works for me:
```nix
    doCheck = true;
    checkPhase = ''
      npm run test
    '';
