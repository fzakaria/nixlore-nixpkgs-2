From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egl-wayland: 1.1.7 -> 1.1.9
Date: Fri, 19 Nov 2021 21:14:33 +0000
Message-ID: <138180.c974476984@nixpkgs.nixlore.dev>
In-Reply-To: <138180@nixpkgs.nixlore.dev>
References: <138180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138180#issuecomment-974476984
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The GBM_BACKENDS_PATH environment setting from my earlier snippet does not appear to be needed anymore. That was left over from an earlier attempt at getting this working.

This is false. It is needed; the setting simply has no effect _on applications_. It's probably affecting Xwayland.

Without it, GLX doesn't work. So while this PR is still a step in the right direction, it's incomplete on its own.
