From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: 2021.4.1 -> 2021.4.2
Date: Fri, 09 Apr 2021 23:01:58 +0000
Message-ID: <118943.r632839847@nixpkgs.nixlore.dev>
In-Reply-To: <118943@nixpkgs.nixlore.dev>
References: <118943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118943#pullrequestreview-632839847
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far from `nix-review`:

```bash
[...]
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
builder for '/nix/store/xjy0d2plc8m5kps6qc2kj9mgzclglkih-python3.8-pykodi-0.2.5.drv' failed with exit code 1; last 10 log lines:
  adding 'pykodi-0.2.5.dist-info/top_level.txt'
  adding 'pykodi-0.2.5.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/pykodi-0.2.5/dist /build/pykodi-0.2.5
  Processing ./pykodi-0.2.5-py3-none-any.whl
  ERROR: Could not find a version that satisfies the requirement jsonrpc-websocket>=3.0.0 (from pykodi)
  ERROR: No matching distribution found for jsonrpc-websocket>=3.0.0
```
