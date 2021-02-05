From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: 2021.2.0 -> 2021.2.1
Date: Fri, 05 Feb 2021 15:22:50 +0000
Message-ID: <112038.c774098744@nixpkgs.nixlore.dev>
In-Reply-To: <112038@nixpkgs.nixlore.dev>
References: <112038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112038#issuecomment-774098744
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting:

```bash
[...]
      warnings.warn(
  
  -- Docs: https://docs.pytest.org/en/stable/warnings.html
  =========================== short test summary info ============================
  ERROR tests/components/ssdp/test_init.py::test_scan_match_st[pyloop] - Runtim...
  ====== 2978 passed, 1 skipped, 11 warnings, 1 error in 129.76s (0:02:09) =======
cannot build derivation '/nix/store/c6l1dl6ac0w74pax975vflqga6795wlv-env.drv': 1 dependencies couldn't be built
[...]
```
