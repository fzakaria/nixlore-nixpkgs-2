From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_openssh:_add_patch_from_debian_to_display_ssh-k?= =?utf-8?q?eygen_command_when_hos=E2=80=A6?=
Date: Fri, 19 Nov 2021 03:32:18 +0000
Message-ID: <146562.c973700847@nixpkgs.nixlore.dev>
In-Reply-To: <146562@nixpkgs.nixlore.dev>
References: <146562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146562#issuecomment-973700847
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream WONTFIX rationale:

> I think encouraging cut-and-pasting something in response to a key
mismatch warning instead of having people *thinking* about the key
change and why it changed is not a good idea

> Sorry, but having the error message suggest something that is exactly the wrong thing to do in the case of an active MITM attack is not something we want to do.

https://bugzilla.mindrot.org/show_bug.cgi?id=1843
