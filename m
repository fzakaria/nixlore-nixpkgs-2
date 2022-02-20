From: "LHurttila" <LHurttila@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```nixos-rebuild test``` with ```users.mutableUsers = false;``` erases user and root credentials permanently
Date: Sun, 20 Feb 2022 15:32:26 +0000
Message-ID: <161072.c1046262991@nixpkgs.nixlore.dev>
In-Reply-To: <161072@nixpkgs.nixlore.dev>
References: <161072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161072#issuecomment-1046262991
X-GitHub-Login: LHurttila
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chvp The behaviour is expected on  ```users.mutableUsers = false; ``` part of the issue. Same can not be said for  ```nixos-rebuild test``` or then the documentation is wrong or at the very least overly simplified.

From https://nixos.org/manual/nixos/stable/#sec-changing-config:
 
"You can also do ```nixos-rebuild test ```

to build the configuration and switch the running system to it, but without making it the boot default. **So if (say) the configuration locks up your machine, you can just reboot to get back to a working configuration."**
