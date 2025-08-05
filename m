From: "peterablehmann" <peterablehmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package racadm
Date: Tue, 05 Aug 2025 17:44:26 +0000
Message-ID: <209943.c3156046879@nixpkgs.nixlore.dev>
In-Reply-To: <209943@nixpkgs.nixlore.dev>
References: <209943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209943#issuecomment-3156046879
X-GitHub-Login: peterablehmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using downloads.dell.com instead of dl.dell.com works.
```
~# curl https://downloads.dell.com/FOLDER08637461M/1/DellEMC-iDRACTools-Web-LX-10.3.0.0-4945_A00.tar.gz --output racadm.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 13.1M  100 13.1M    0     0  79.9M      0 --:--:-- --:--:-- --:--:-- 80.1M
```
