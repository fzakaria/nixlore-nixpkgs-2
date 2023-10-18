From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] auto-cpufreq: 1.9.9 -> 2.2.0
Date: Wed, 18 Oct 2023 10:52:59 +0000
Message-ID: <258684.r1684745230@nixpkgs.nixlore.dev>
In-Reply-To: <258684@nixpkgs.nixlore.dev>
References: <258684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258684#pullrequestreview-1684745230
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Running `auto-cpufreq-gtk` in a nix-shell results in an error:
```
Traceback (most recent call last):
  File "/nix/store/m6c995hay2sa1wh0yjsp3c6mmp7w0r2j-python3.10-auto-cpufreq-2.0.0/bin/..auto-cpufreq-gtk-wrapped-wrapped", line 15, in <module>
    win = ToolWindow()
  File "/nix/store/m6c995hay2sa1wh0yjsp3c6mmp7w0r2j-python3.10-auto-cpufreq-2.0.0/lib/python3.10/site-packages/auto_cpufreq/gui/app.py", line 30, in __init__
    self.load_css()
  File "/nix/store/m6c995hay2sa1wh0yjsp3c6mmp7w0r2j-python3.10-auto-cpufreq-2.0.0/lib/python3.10/site-packages/auto_cpufreq/gui/app.py", line 92, in load_css
    self.gtk_provider.load_from_file(Gio.File.new_for_path(CSS_FILE))
gi.repository.GLib.GError: gtk-css-provider-error-quark: <broken file>:1:0Failed to import: Error opening file /usr/local/share/auto-cpufreq/scripts/style.css: No such file or directory (2)
```
