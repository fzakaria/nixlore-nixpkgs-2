From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-server: 8.0.7 -> 8.0.8
Date: Sat, 29 Jan 2022 08:22:13 +0000
Message-ID: <157180.c1024864857@nixpkgs.nixlore.dev>
In-Reply-To: <157180@nixpkgs.nixlore.dev>
References: <157180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157180#issuecomment-1024864857
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I ended up with the same conclusion (I somehow missed the previous PR :/ ), `seafile-admin` is also broken:

```
./result/bin/seafile-admin 
  File "/home/thomas/Workspace/Packaging/nixpkgs/./result/bin/seafile-admin", line 12
    print 'Python 3 not supported yet. Quit now'
          ^
SyntaxError: Missing parentheses in call to 'print'. Did you mean print('Python 3 not supported yet. Quit now')?
```
