From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.gdcm: 3.0.6 -> 3.0.7
Date: Sun, 05 Jul 2020 23:13:55 +0000
Message-ID: <92377.c653951238@nixpkgs.nixlore.dev>
In-Reply-To: <92377@nixpkgs.nixlore.dev>
References: <92377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92377#issuecomment-653951238
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfmoraes to defer bash expansion, you can use the `placholder` builltin. 

e.g
```
${placeholder "out"}/${python.sitePackages}
```
