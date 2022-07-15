From: "rascal999" <rascal999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker bypasses NixOS firewall exposing ports on the external interface
Date: Fri, 15 Jul 2022 08:19:29 +0000
Message-ID: <111852.c1185300005@nixpkgs.nixlore.dev>
In-Reply-To: <111852@nixpkgs.nixlore.dev>
References: <111852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111852#issuecomment-1185300005
X-GitHub-Login: rascal999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran across this issue today - this is a problem which needs a solution, or at least a warning. The firewall is basically broken in certain situations, and if I didn't test access I would be unaware. ~~https://nixos.wiki/wiki/Firewall does not mention that the firewall doesn't work with docker.~~ I've added a warning about this.

@egasimus solution is valid but should not be required, the firewall should do its job. Has this issue really been open for ~18 months?
