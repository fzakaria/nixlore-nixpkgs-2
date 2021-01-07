From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replace wpa_supplicant with iwd in the (minimal) iso image
Date: Thu, 07 Jan 2021 07:09:21 +0000
Message-ID: <105560.c755931385@nixpkgs.nixlore.dev>
In-Reply-To: <105560@nixpkgs.nixlore.dev>
References: <105560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105560#issuecomment-755931385
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @xaverdh, sorry for the delay, I've only now managed to test this. I've added `EAP-PEAP-ServerDomainMask` again, as you suggested, no luck unfortunately. The answer is always the same: bad_certificate :(

Did you put the right domain in there? I had to load for example:

```
EAP-TTLS-ServerDomainMask=radius01.is.ed.ac.uk
```

instead of just `ed.ac.uk`.
