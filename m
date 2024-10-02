From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: keyring-pass
Date: Wed, 02 Oct 2024 07:38:20 +0000
Message-ID: <241660.c2387818538@nixpkgs.nixlore.dev>
In-Reply-To: <241660@nixpkgs.nixlore.dev>
References: <241660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241660#issuecomment-2387818538
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently looks test failed?
```
Running phase: pythonCatchConflictsPhase
Traceback (most recent call last):
  File "/nix/store/ycp9b1sllqhkj4rlcmrhppw8919hf9h5-python3.12-keyring-25.4.0/bin/.keyring-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/ycp9b1sllqhkj4rlcmrhppw8919hf9h5-python3.12-keyring-25.4.0/lib/python3.12/site-packages/keyring/cli.py", line 219, in main
    return cli.run(argv)
           ^^^^^^^^^^^^^
  File "/nix/store/ycp9b1sllqhkj4rlcmrhppw8919hf9h5-python3.12-keyring-25.4.0/lib/python3.12/site-packages/keyring/cli.py", line 120, in run
    return method()
           ^^^^^^^^
  File "/nix/store/ycp9b1sllqhkj4rlcmrhppw8919hf9h5-python3.12-keyring-25.4.0/lib/python3.12/site-packages/keyring/cli.py", line 132, in do_get
    getattr(self, f'_emit_{self.output_format}')(credential)
  File "/nix/store/ycp9b1sllqhkj4rlcmrhppw8919hf9h5-python3.12-keyring-25.4.0/lib/python3.12/site-packages/keyring/cli.py", line 140, in _emit_plain
    if credential.username:
       ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ycp9b1sllqhkj4rlcmrhppw8919hf9h5-python3.12-keyring-25.4.0/lib/python3.12/site-packages/keyring/credentials.py", line 39, in username
    raise ValueError("Anonymous credential has no username")
ValueError: Anonymous credential has no username
```
