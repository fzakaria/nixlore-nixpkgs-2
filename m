From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async-upnp-client: 0.19.2 -> 0.20.0
Date: Tue, 24 Aug 2021 10:56:29 +0000
Message-ID: <135038.c904536868@nixpkgs.nixlore.dev>
In-Reply-To: <135038@nixpkgs.nixlore.dev>
References: <135038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135038#issuecomment-904536868
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Breaking change: The target_ip argument of search.SSDPListener has been dropped and replaced with target which takes a AddressTupleVXType 

```
ERROR:homeassistant:Error doing job: Task exception was never retrieved
Traceback (most recent call last):
  File "/build/source/homeassistant/components/ssdp/__init__.py", line 249, in async_start
    SSDPListener(
  File "/build/source/tests/components/ssdp/test_init.py", line 599, in _generate_fake_ssdp_listener
    listener = SSDPListener(*args, **kwargs)
TypeError: __init__() got an unexpected keyword argument 'target_ip'
```

FYI: This update broke home-assistant.
