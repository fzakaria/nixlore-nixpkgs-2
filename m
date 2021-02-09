From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker bypasses NixOS firewall exposing ports on the external interface
Date: Tue, 09 Feb 2021 22:40:00 +0000
Message-ID: <111852.c776292594@nixpkgs.nixlore.dev>
In-Reply-To: <111852@nixpkgs.nixlore.dev>
References: <111852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111852#issuecomment-776292594
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis I agree that using podman is the preferred solution.

To resolve this particular bug either Docker needs to be removed as an `oci-containers` backend or if the `ports` option is used then Docker's firewall rules should be disabled and correctly crafted firewall rules inserted in their place.
