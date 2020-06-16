From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-offline: 1.8.1 -> 1.8.2
Date: Tue, 16 Jun 2020 23:06:06 +0000
Message-ID: <90298.c645055284@nixpkgs.nixlore.dev>
In-Reply-To: <90298@nixpkgs.nixlore.dev>
References: <90298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90298#issuecomment-645055284
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `apt-offline` fails with the following error:
```
Traceback (most recent call last):
  File "/nix/store/v361mdv9xhdr7p89zl9gapmpskzkmsw1-apt-offline-1.8.2/bin/.apt-offline-wrapped", line 26, in <module>
    from apt_offline_core.AptOfflineCoreLib import main
  File "/nix/store/v361mdv9xhdr7p89zl9gapmpskzkmsw1-apt-offline-1.8.2/lib/python3.7/site-packages/apt_offline_core/AptOfflineCoreLib.py", line 45, in <module>
    import apt
ModuleNotFoundError: No module named 'apt'

```
