From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timescale-prometheus: init at 0.1.0-beta.1
Date: Thu, 13 Aug 2020 17:44:32 +0000
Message-ID: <95359.c673615930@nixpkgs.nixlore.dev>
In-Reply-To: <95359@nixpkgs.nixlore.dev>
References: <95359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95359#issuecomment-673615930
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
builder for '/nix/store/qjjgpyn3xxvb0g82lp6m87qswqiwds6z-timescale-prometheus-0.1.0-beta.1.drv' failed with exit code 1; last 10 log lines:
  === CONT  TestEntryNotFound
  --- PASS: TestEntryNotFound (0.00s)
  === CONT  TestBatch
  --- PASS: TestBatch (0.00s)
  --- PASS: TestCacheGetRandomly (0.63s)
  PASS
  ok        github.com/timescale/timescale-prometheus/pkg/clockcache        0.628s
  Error setting up container failed to create container: creating reaper failed: Cannot connect to the Docker daemon at unix:///var/run/docker.sock. Is the docker daemon running?
  FAIL        github.com/timescale/timescale-prometheus/pkg/internal/testhelpers      0.005s
  FAIL
cannot build derivation '/nix/store/sxiw04a92xvcdq09z9ndyhfs6q45jpgm-env.drv': 1 dependencies couldn't be built
[0 built (1 failed)]
error: build of '/nix/store/sxiw04a92xvcdq09z9ndyhfs6q45jpgm-env.drv' failed
```
