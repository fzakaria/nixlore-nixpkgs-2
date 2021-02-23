From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pulseaudio: add hsphfpd support
Date: Tue, 23 Feb 2021 17:53:33 +0000
Message-ID: <103225.c784387221@nixpkgs.nixlore.dev>
In-Reply-To: <103225@nixpkgs.nixlore.dev>
References: <103225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103225#issuecomment-784387221
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Simple example of telephony agent which automatically accepts all incoming
calls is in file telephony_client.pl. To start this example, just run:

  ./telephony_client.pl

Telephony agent can be started or stopped at any time, hsphfd will take care
to properly initialize connection even if agent is started after HFP connection
is already setup.
```

May be useless in functionality but I'm pretty sure it's some required(?) part of the stack. It shouldn't be failing, or at least it didn't while I used it.
