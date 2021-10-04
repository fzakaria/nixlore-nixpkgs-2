From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantheon.switchboard-plug-parental-controls: init at 8.0.1
Date: Mon, 04 Oct 2021 05:47:14 +0000
Message-ID: <140430.c933161611@nixpkgs.nixlore.dev>
In-Reply-To: <140430@nixpkgs.nixlore.dev>
References: <140430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140430#issuecomment-933161611
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Settings are there, but the backend service seem to be missing.

```
[davidak@gaming:~]$ io.elementary.switchboard 

** (.io.elementary.switchboard-wrapped_:2492): WARNING **: 07:44:29.940: Reader.vala:41: Failed to open file “/etc/security/time.conf”: No such file or directory

** (.io.elementary.switchboard-wrapped_:2492): CRITICAL **: 07:44:29.941: Utils.vala:82: Error calling StartServiceByName for org.pantheon.ParentalControls: Unit pantheon-parental-controls.service not found., using dummy parental controls backend

** (.io.elementary.switchboard-wrapped_:2492): WARNING **: 07:44:29.966: AppsView.vala:232: Unable to get malcontent app filter: App filtering is globally disabled

** (.io.elementary.switchboard-wrapped_:2492): WARNING **: 07:44:41.506: AppsView.vala:189: Failed to set malcontent app filter: GDBus.Error:org.freedesktop.DBus.Error.InvalidArgs: No such interface “com.endlessm.ParentalControls.AppFilter”
```
