From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onionshare: 2.3.3 -> 2.4
Date: Wed, 29 Sep 2021 07:09:39 +0000
Message-ID: <139606.c929899060@nixpkgs.nixlore.dev>
In-Reply-To: <139606@nixpkgs.nixlore.dev>
References: <139606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139606#issuecomment-929899060
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixpkgs-review` happy, nixos x86_64. Seems to work.
> 
> On macos 10.15 just a single test is failing which is annoying, but nothing new:
> 
> ```
> >           assert webhook_url == "http://127.0.0.1:1337/example"
> E           AssertionError: assert None == 'http://127.0.0.1:1337/example'
> 
> tests/test_cli_web.py:166: AssertionError
> ----------------------------- Captured stdout call -----------------------------
> Sep 28, 10:16PM: Upload of total size 269.0 B is starting
> Could not create OnionShare data folder: /var/empty/OnionShare/2021-09-28/221629
> =========================== short test summary info ============================
> FAILED tests/test_cli_web.py::TestWeb::test_receive_mode_webhook - AssertionE..
> ```

should I disable that test?
