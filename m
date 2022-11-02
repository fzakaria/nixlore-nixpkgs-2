From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stunnel: 5.65 -> 5.66
Date: Wed, 02 Nov 2022 23:19:08 +0000
Message-ID: <198927.c1301483040@nixpkgs.nixlore.dev>
In-Reply-To: <198927@nixpkgs.nixlore.dev>
References: <198927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198927#issuecomment-1301483040
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you should use https://www.stunnel.org/archive/5.x/ URLs.  This one doesn't work already:
```
trying https://www.stunnel.org/downloads/stunnel-5.66.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   196    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download stunnel-5.66.tar.gz from any mirror
```
