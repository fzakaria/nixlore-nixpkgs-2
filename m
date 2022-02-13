From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-nextcloud-exporter: 0.4.0 -> 0.5.0
Date: Sun, 13 Feb 2022 02:32:17 +0000
Message-ID: <159696.r880930507@nixpkgs.nixlore.dev>
In-Reply-To: <159696@nixpkgs.nixlore.dev>
References: <159696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159696#pullrequestreview-880930507
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
nextcloud: must succeed: curl -sSf http://localhost:9205/metrics | grep 'nextcloud_up 1'
nextcloud # [   16.922207] nextcloud-exporter[794]: level=error msg="Error during scrape: unexpected status code: 404"
nextcloud: output:
cleanup
kill machine (pid 8)
nextcloud # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/afi0ysqw20yiiw2gr2d28dx40bc4ddf8-python3-3.9.10/bin/python3.9)
(finished: cleanup, in 0.03 seconds)
Traceback (most recent call last):
  File "/nix/store/695abwjbz6syi8g553a7if8w7745qf6j-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/695abwjbz6syi8g553a7if8w7745qf6j-nixos-test-driver-1.1/lib/python3.9/site-packages/test_driver/__init__.py", line 114, in main
    driver.run_tests()
  File "/nix/store/695abwjbz6syi8g553a7if8w7745qf6j-nixos-test-driver-1.1/lib/python3.9/site-packages/test_driver/driver.py", line 145, in run_tests
    self.test_script()
  File "/nix/store/695abwjbz6syi8g553a7if8w7745qf6j-nixos-test-driver-1.1/lib/python3.9/site-packages/test_driver/driver.py", line 141, in test_script
    exec(self.tests, symbols, None)
  File "<string>", line 5, in <module>
  File "/nix/store/695abwjbz6syi8g553a7if8w7745qf6j-nixos-test-driver-1.1/lib/python3.9/site-packages/test_driver/machine.py", line 562, in succeed
    raise Exception(
Exception: command `curl -sSf http://localhost:9205/metrics | grep 'nextcloud_up 1'` failed (exit code 1)
```
