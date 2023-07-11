From: "arbv" <arbv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling `fprintd` prevents authentication with password in graphical applications
Date: Tue, 11 Jul 2023 07:19:50 +0000
Message-ID: <171136.c1630283776@nixpkgs.nixlore.dev>
In-Reply-To: <171136@nixpkgs.nixlore.dev>
References: <171136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171136#issuecomment-1630283776
X-GitHub-Login: arbv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @arbv That config makes my auth experience a lot nicer ([commit](https://github.com/emmettbutler/emmettbutler/commit/fa5ac09598b6f5feb0be5d17b4748519c18c038e))! The long timeout on fingerprint reading and password checking is gone now. I'm using GDM. Thanks! 

You are welcome! You may also want to disable fingerprinting for `polkit-1`, too (so that GUI apps asking for permission elevation would ask you for a password too).
