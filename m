From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins-job-builder: 3.5.0 -> 3.6.0
Date: Mon, 02 Nov 2020 19:14:56 +0000
Message-ID: <102465.c720671142@nixpkgs.nixlore.dev>
In-Reply-To: <102465@nixpkgs.nixlore.dev>
References: <102465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102465#issuecomment-720671142
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin manual build
```
..................................................................................................................................................................................[10/30603]...................................................WARNING:root:JENKINS_API_EXTRA_HEADERS adds these HTTP headers: ['X-Auth: 123', 'X-Key: 234']                                            .WARNING:root:JENKINS_API_EXTRA_HEADERS adds these HTTP headers: ['X-Auth: 123', 'X-Key: 234']                                                                                              .....................E...........................................................................................................................................................................................................................................................................................                                                                       ======================================================================                                                                                                                      ERROR: test_jenkins_open_no_timeout (tests.test_jenkins_sockets.JenkinsRequestTimeoutTests)                                                                                                 tests.test_jenkins_sockets.JenkinsRequestTimeoutTests.test_jenkins_open_no_timeout                                                                                                          ----------------------------------------------------------------------                                                                                                                      Traceback (most recent call last):                                                                                                                                                          testtools.testresult.real._StringException: Empty attachments:                                                                                                                                timeout-tests-messages

Traceback (most recent call last):
  File "/private/tmp/nix-build-python3.8-python-jenkins-1.7.0.drv-0/python-jenkins-1.7.0/tests/test_jenkins_sockets.py", line 42, in test_jenkins_open_no_timeout
    time_limit(0.5, self.messages,
  File "/private/tmp/nix-build-python3.8-python-jenkins-1.7.0.drv-0/python-jenkins-1.7.0/tests/helper.py", line 50, in time_limit
    p.start()
  File "/nix/store/65gmh01007csxmd6bbkvas8zkhlw0k7n-python3-3.8.6/lib/python3.8/multiprocessing/process.py", line 121, in start
    self._popen = self._Popen(self)
  File "/nix/store/65gmh01007csxmd6bbkvas8zkhlw0k7n-python3-3.8.6/lib/python3.8/multiprocessing/context.py", line 224, in _Popen
    return _default_context.get_context().Process._Popen(process_obj)
  File "/nix/store/65gmh01007csxmd6bbkvas8zkhlw0k7n-python3-3.8.6/lib/python3.8/multiprocessing/context.py", line 284, in _Popen
    return Popen(process_obj)
  File "/nix/store/65gmh01007csxmd6bbkvas8zkhlw0k7n-python3-3.8.6/lib/python3.8/multiprocessing/popen_spawn_posix.py", line 32, in __init__
    super().__init__(process_obj)
  File "/nix/store/65gmh01007csxmd6bbkvas8zkhlw0k7n-python3-3.8.6/lib/python3.8/multiprocessing/popen_fork.py", line 19, in __init__
    self._launch(process_obj)
  File "/nix/store/65gmh01007csxmd6bbkvas8zkhlw0k7n-python3-3.8.6/lib/python3.8/multiprocessing/popen_spawn_posix.py", line 47, in _launch
    reduction.dump(process_obj, fp)
  File "/nix/store/65gmh01007csxmd6bbkvas8zkhlw0k7n-python3-3.8.6/lib/python3.8/multiprocessing/reduction.py", line 60, in dump
    ForkingPickler(file, protocol).dump(obj)
AttributeError: Can't pickle local object 'time_limit.<locals>.capture_results'


----------------------------------------------------------------------
Ran 600 tests in 21.182s

FAILED (errors=1)
builder for '/nix/store/nrz72qz14f07x24dw6iy4hz2ad9ix3rx-python3.8-python-jenkins-1.7.0.drv' failed with exit code 1
cannot build derivation '/nix/store/a00mrlrj1667f4lv84p0xviyy25c1dn8-python3.8-jenkins-job-builder-3.6.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/a00mrlrj1667f4lv84p0xviyy25c1dn8-python3.8-jenkins-job-builder-3.6.0.drv' failed
```
