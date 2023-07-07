From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11/display-managers: don't touch graphical-session.target in xsession-wrapper
Date: Fri, 07 Jul 2023 18:50:32 +0000
Message-ID: <233981.c1625885164@nixpkgs.nixlore.dev>
In-Reply-To: <233981@nixpkgs.nixlore.dev>
References: <233981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233981#issuecomment-1625885164
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The purpose of this PR is to stop breaking things that actually rely on a graphical session being fully started. Right now every autostart application is basically racing the session setup to determine whether it gets the right environment set up.
