From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Python: change bootstrapping.
Date: Fri, 18 Aug 2023 06:23:00 +0000
Message-ID: <248866.c1683412304@nixpkgs.nixlore.dev>
In-Reply-To: <248866@nixpkgs.nixlore.dev>
References: <248866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248866#issuecomment-1683412304
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pg8000` will need to be fixed
```
adding license file 'LICENSE'
writing manifest file 'pg8000.egg-info/SOURCES.txt'

ERROR Missing dependencies:
        versioningit>=2.1.0
```
After that we can trigger hydra again.
