From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JetBrains applications/products installed using JetBrains Toolbox won't start
Date: Thu, 21 Mar 2024 10:34:04 +0000
Message-ID: <240444.c2011880329@nixpkgs.nixlore.dev>
In-Reply-To: <240444@nixpkgs.nixlore.dev>
References: <240444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240444#issuecomment-2011880329
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I launch an IDE using the `jetbrains-toolbox` app git works fine. When I start the IDE externally, any git server communication fails with the following error:

```
unable to access 'https://git.example.org/foo/bar.git/': server certificate verification failed. CAfile: none CRLfile: none
```

Is there a workaround to make the system CA bundle available?
