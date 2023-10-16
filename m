From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.sphinx-sitemap: init at 2.5.1
Date: Mon, 16 Oct 2023 12:29:40 +0000
Message-ID: <260274.c1764371405@nixpkgs.nixlore.dev>
In-Reply-To: <260274@nixpkgs.nixlore.dev>
References: <260274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260274#issuecomment-1764371405
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not look like it ran any test.
```
Executing pytestCheckPhase
============================= test session starts ==============================
platform darwin -- Python 3.10.12, pytest-7.4.0, pluggy-1.2.0
rootdir: /private/tmp/nix-build-python3.10-sphinx-sitemap-2.5.1.drv-0/sphinx-sitemap-2.5.1
collected 4 items                                                              
cache -- .../_pytest/cacheprovider.py:528
    Return a cache object that can persist state between testing sessions.
capsysbinary -- .../_pytest/capture.py:1001
    Enable bytes capturing of writes to ``sys.stdout`` and ``sys.stderr``.
capfd -- .../_pytest/capture.py:1029
    Enable text capturing of writes to file descriptors ``1`` and ``2``.
capfdbinary -- .../_pytest/capture.py:1057
    Enable bytes capturing of writes to file descriptors ``1`` and ``2``.
capsys -- .../_pytest/capture.py:973
    Enable text capturing of writes to ``sys.stdout`` and ``sys.stderr``.
doctest_namespace [session scope] -- .../_pytest/doctest.py:737
    Fixture that returns a :py:class:`dict` that will be injected into the
    namespace of doctests.
pytestconfig [session scope] -- .../_pytest/fixtures.py:1353
    Session-scoped fixture that returns the session's :class:`pytest.Config`
    object.
record_property -- .../_pytest/junitxml.py:282
    Add extra properties to the calling test.
record_xml_attribute -- .../_pytest/junitxml.py:305
    Add extra xml attributes to the tag for the calling test.
record_testsuite_property [session scope] -- .../_pytest/junitxml.py:343
    Record a new ``<property>`` tag as child of the root ``<testsuite>``.
tmpdir_factory [session scope] -- .../_pytest/legacypath.py:302
    Return a :class:`pytest.TempdirFactory` instance for the test session.
tmpdir -- .../_pytest/legacypath.py:309
    Return a temporary directory path object which is unique to each test
    function invocation, created as a sub directory of the base temporary
    directory.
caplog -- .../_pytest/logging.py:570
    Access and control log capturing.
monkeypatch -- .../_pytest/monkeypatch.py:30
    A convenient fixture for monkey-patching.
recwarn -- .../_pytest/recwarn.py:30
    Return a :class:`WarningsRecorder` instance that records all warnings emitted by test functions.
tmp_path_factory [session scope] -- .../_pytest/tmpdir.py:245
    Return a :class:`pytest.TempPathFactory` instance for the test session.
tmp_path -- .../_pytest/tmpdir.py:260
    Return a temporary directory path object which is unique to each test
    function invocation, created as a sub directory of the base temporary
    directory.
============================ no tests ran in 0.01s =============================
Finished executing pytestCheckPhase
```
