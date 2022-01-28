From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.bluetooth.hsphfpd.enable results in failing telephony_client
Date: Fri, 28 Jan 2022 10:46:02 +0000
Message-ID: <114222.c1024095348@nixpkgs.nixlore.dev>
In-Reply-To: <114222@nixpkgs.nixlore.dev>
References: <114222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114222#issuecomment-1024095348
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use the following to avoid the error:

```
systemd.user.services.telephony_client.enable = false;
```
