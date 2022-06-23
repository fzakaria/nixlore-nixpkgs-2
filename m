From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Thu, 23 Jun 2022 23:07:18 +0000
Message-ID: <177530.c1164996466@nixpkgs.nixlore.dev>
In-Reply-To: <177530@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#issuecomment-1164996466
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So your patch is very similar to what I tried yesterday. Both result in the same error:
```
python3.9-PyQt6-WebEngine>       if module is None:
python3.9-PyQt6-WebEngine>   UnboundLocalError: local variable 'module' referenced before assignment
python3.9-PyQt6-WebEngine>   error: subprocess-exited-with-error
``
