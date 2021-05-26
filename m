From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] wordpress: 5.6.2 -> 5.6.4
Date: Wed, 26 May 2021 18:50:33 +0000
Message-ID: <124517.c849034007@nixpkgs.nixlore.dev>
In-Reply-To: <124517@nixpkgs.nixlore.dev>
References: <124517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124517#issuecomment-849034007
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt According to https://stackoverflow.com/a/33021401 you can test this by executing
```bash
( trap '' pipe; var=`< /dev/urandom tr -dc _A-Z-a-z-0-9 | head -c8` )
```
The question now is why pipe is not trapped when I execute this command locally on my machine (without the explicit trapping) but is in the systemd service.
