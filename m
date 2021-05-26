From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: TESTING, DON'T MERGE
Date: Wed, 26 May 2021 12:04:04 +0000
Message-ID: <124445.c848712222@nixpkgs.nixlore.dev>
In-Reply-To: <124445@nixpkgs.nixlore.dev>
References: <124445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124445#issuecomment-848712222
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are passing locally:
```bash
[...]
  RuntimeError: Event loop is closed

    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/warnings.html
==== 11713 passed, 8 skipped, 2 xfailed, 617 warnings in 2505.51s (0:41:45) ====
DEBUG:pysonos.data_structures_entry:pysonos.data_structures_entry imported
DEBUG:pyvera:DEBUG logging is ON
Finished executing pytestCheckPhase
pytestcachePhase
/nix/store/k3qyfx2dbpwysmvd198hf7wsa63vfbs7-homeassistant-2021.5.5          
```
---

Same hardware with `nix-review`:

Result of `nixpkgs-review pr 124445` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- home-assistant

---

`zha` is super slow for me. For the last three run my Pi was running out of resources in the high 90s. No failing tests, though.
