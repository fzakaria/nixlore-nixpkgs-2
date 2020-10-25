From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.feedparser: 5.2.1 -> 6.0.1
Date: Sun, 25 Oct 2020 13:32:31 +0000
Message-ID: <101635.c716148961@nixpkgs.nixlore.dev>
In-Reply-To: <101635@nixpkgs.nixlore.dev>
References: <101635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101635#issuecomment-716148961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think they fails are unrelated to this PR:

```
wrapping `/nix/store/hzs5pfk5r3s3b4khrvcj83j7bmvirxmi-quodlibet-xine-full-4.2.1/bin/.operon-wrapped'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
dbus[666]: Failed to start message bus: Failed to open "/etc/dbus-1/session.conf": No such file or directory
/build/quodlibet-4.2.1/quodlibet/formats/_audio.py:1019: SyntaxWarning: "is" with a literal. Did you mean "=="?
  if profile is "none":
Gtk.init failed
/nix/store/3wsc5pi02dsbzbzyhrnm4a69xis42hn4-xvfb-run/bin/.xvfb-run-wrapped: line 186: kill: (657) - No such process
```

```
wrapping `/nix/store/7sf6fnkrkw4carhlaw2kf33q9n69ypis-quodlibet-full-4.2.1/bin/.operon-wrapped'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
dbus[666]: Failed to start message bus: Failed to open "/etc/dbus-1/session.conf": No such file or directory
/build/quodlibet-4.2.1/quodlibet/formats/_audio.py:1019: SyntaxWarning: "is" with a literal. Did you mean "=="?
  if profile is "none":
Gtk.init failed
/nix/store/3wsc5pi02dsbzbzyhrnm4a69xis42hn4-xvfb-run/bin/.xvfb-run-wrapped: line 186: kill: (657) - No such process
```
