From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09, regression] LUKS2 password not accepted on boot
Date: Wed, 04 Nov 2020 11:41:19 +0000
Message-ID: <102665.c721683120@nixpkgs.nixlore.dev>
In-Reply-To: <102665@nixpkgs.nixlore.dev>
References: <102665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102665#issuecomment-721683120
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Kernel: `5.4.73 #1-NixOS SMP Thu Oct 29 08:58:11 UTC 2020 x86_64 GNU/Linux` (No customization.)

In stage 1 I get the prompt `Passphrase for [...]:`, then after entering the passphrase:

```
Verifying passphrase for [...].
..Discard/TRIM is not supported.
 - failure
Passphrase for [...]:
```

If I disable Discard/Trim in my configuration, the fist message after `Verifying` is sth. like `starting device mapper`.
