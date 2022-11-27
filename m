From: "gefla" <gefla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vector-test1 failure
Date: Sun, 27 Nov 2022 16:58:27 +0000
Message-ID: <203292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203292
X-GitHub-Login: gefla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
```
# curl https://hydra.nixos.org/build/199992662/reproduce | bash
```

### Build log
```
Failed to load ["/nix/store/6b7gy097b0aisxli50z7cwpcs5w9a51d-vector.toml"]
--------------------------------------------------------------------------
x unknown variant `ndjson`, expected one of `avro`, `gelf`, `json`, `logfmt`, `native`, `native_json`, `raw_message`, `text` for key `sinks.file`
```

### Additional context
File sink encoding `ndjson` isn't supported in recent versions.

@happysalada

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203292
