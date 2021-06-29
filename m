From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mcstatus: 6.1.0 -> 6.1.2
Date: Tue, 29 Jun 2021 04:56:15 +0000
Message-ID: <128187.c870234835@nixpkgs.nixlore.dev>
In-Reply-To: <128187@nixpkgs.nixlore.dev>
References: <128187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128187#issuecomment-870234835
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure on linux
```
Successfully installed homeassistant-2021.6.6
/tmp/nix-build-homeassistant-2021.6.6.drv-0/source
Finished executing pipInstallPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qbbllv468xipcrg67i85csln4p2fd8pb-homeassistant-2021.6.6
patching script interpreter paths in /nix/store/qbbllv468xipcrg67i85csln4p2fd8pb-homeassistant-2021.6.6
checking for references to /tmp/nix-build-homeassistant-2021.6.6.drv-0/ in /nix/store/qbbllv468xipcrg67i85csln4p2fd8pb-homeassistant-2021.6.6...
Rewriting #!/nix/store/2nhfiak8a30vw67mxksc2kdb69np2jcw-python3-3.8.9/bin/python3.8 to #!/nix/store/2nhfiak8a30vw67mxksc2kdb69np2jcw-python3-3.8.9
wrapping `/nix/store/qbbllv468xipcrg67i85csln4p2fd8pb-homeassistant-2021.6.6/bin/hass'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
no Makefile or custom installCheckPhase, doing nothing
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
pytestCheckPhase
Executing pytestCheckPhase
mkdir: cannot create directory ‘/build/media’: No such file or directory
```
