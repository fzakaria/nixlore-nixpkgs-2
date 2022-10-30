From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-facebook: add new required config option
Date: Sun, 30 Oct 2022 15:01:04 +0000
Message-ID: <198525.c1296279596@nixpkgs.nixlore.dev>
In-Reply-To: <198525@nixpkgs.nixlore.dev>
References: <198525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198525#issuecomment-1296279596
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You did have the right error message. For reference the entire log message with metadata is below (with system-specific information removed).

```json
{
  "CODE_FILE": "/nix/store/hifpjkhq21haj87kmpjd94gk064wgcxx-python3.10-mautrix-0.18.4/lib/python3.10/site-packages/mautrix/bridge/bridge.py",
  "CODE_FUNC": "prepare",
  "CODE_LINE": "126",
  "LOGGER": "mau.init",
  "MESSAGE": "mau.init: Invalid value for homeserver.software in config",
  "PRIORITY": "2",
  "PROCESS_NAME": "MainProcess",
  "SYSLOG_IDENTIFIER": "mautrix-facebook",
  "THREAD_NAME": "MainThread",
  "_COMM": "python",
  "_EXE": "/nix/store/fkcl1wzq3106qqgl84bhgk1lp56q6bzg-python3-3.10.7/bin/python3.10",
  "_SYSTEMD_CGROUP": "/system.slice/mautrix-facebook.service",
  "_SYSTEMD_SLICE": "system.slice",
  "_SYSTEMD_UNIT": "mautrix-facebook.service",
  "_TRANSPORT": "journal",
}
```
