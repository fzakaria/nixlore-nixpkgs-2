From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailman-web does not build on 22.05 and unstable
Date: Thu, 16 Jun 2022 15:50:40 +0000
Message-ID: <177470.c1157825491@nixpkgs.nixlore.dev>
In-Reply-To: <177470@nixpkgs.nixlore.dev>
References: <177470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177470#issuecomment-1157825491
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
commit 3d0a5f73f5436eac1c6c0b4b6210e3b3518dcc83
Author: Miss Islington (bot) <31488909+miss-islington@users.noreply.github.com>
Date:   Sat Apr 30 05:31:37 2022 -0700

    bpo-43323: Fix UnicodeEncodeError in the email module (GH-32137)
    
    
    It was raised if the charset itself contains characters not encodable
    in UTF-8 (in particular \udcxx characters representing non-decodable
    bytes in the source).
    (cherry picked from commit e91dee87edcf6dee5dd78053004d76e5f05456d4)
    
    Co-authored-by: Serhiy Storchaka <storchaka@gmail.com>
