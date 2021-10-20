From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.idna: 3.2 -> 3.3
Date: Wed, 20 Oct 2021 11:09:49 +0000
Message-ID: <142312.c947562815@nixpkgs.nixlore.dev>
In-Reply-To: <142312@nixpkgs.nixlore.dev>
References: <142312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142312#issuecomment-947562815
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg failed with the following:

```

-- Docs: https://docs.pytest.org/en/stable/warnings.html
================= 911 passed, 1 skipped, 20 warnings in 21.37s =================
Finished executing pytestCheckPhase
pytestcachePhase
building of '/nix/store/1ih77c6h88xkajif40gm92gfv1xwah33-python3.9-snitun-0.30.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/3hm0fym2rjlcdph441fk7sa4yyygdwhy-python3.9-hass-nabucasa-0.50.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jl2kx2ar3cn0m39hqbkgnkqfqy6zwy0k-homeassistant-2021.10.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jl2kx2ar3cn0m39hqbkgnkqfqy6zwy0k-homeassistant-2021.10.4.drv' failed
```

Not sure if it is related to this PR.
